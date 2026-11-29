local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer       = Players.LocalPlayer

-- ================= CHỜ GAME LOAD =================
if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- ================= LẤY REMOTE SPIN =================
local knit, services, styleService
local spinRemote

local ok, err = pcall(function()
    knit = ReplicatedStorage:WaitForChild("Packages", 10):WaitForChild("Knit", 5)
    services = knit:WaitForChild("Services", 5)
    styleService = services:WaitForChild("StyleService", 5)
    spinRemote = styleService:WaitForChild("RE", 5):WaitForChild("Spin", 5)
end)

if not ok or not spinRemote then
    warn("[InfSpin] Không tìm thấy Spin Remote. Kiểm tra game đã vào lobby chưa.")
    return
end

-- ================= HÀM GỬI BINARY =================
-- Gửi "\255" để server không deserialize được → không lưu data
-- Kết quả: spin không bị trừ, có thể quay liên tục
local function fireInfSpin()
    pcall(function()
        spinRemote:FireServer("\255")
    end)
end

-- ================= VÒNG LẶP TỰ ĐỘNG =================
local running = true
local delay = 0.1  -- giây giữa các lần spin

task.spawn(function()
    while running do
        fireInfSpin()
        task.wait(delay)
    end
end)

-- ================= API ĐIỀU KHIỂN =================
_G.InfSpin = {
    Start = function()
        running = true
        print("[InfSpin] Bắt đầu auto spin")
    end,
    Stop = function()
        running = false
        print("[InfSpin] Dừng auto spin")
    end,
    SetDelay = function(s)
        delay = math.max(0.05, s)
    end,
    FireOnce = function()
        fireInfSpin()
        print("[InfSpin] Đã gửi 1 lần spin")
    end,
}

print("[InfSpin] Loaded. Tự động spin đang chạy. _G.InfSpin.Stop() để dừng.")
