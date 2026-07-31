-- Delta Mobile Script for [FPS] Флик (аниме-стиль)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Настройки
local Settings = {
    Aimbot = false,
    AimPart = "Head",
    ESP = false,
    NoRecoil = false,
    FastReload = false,
    AutoSprint = false,
    Smoothness = 0.3,
    FOV = 150,
}

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui

-- Аниме-иконка (катана)
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Size = UDim2.new(0, 70, 0, 70)
ToggleButton.Position = UDim2.new(0, 15, 0, 60)
ToggleButton.BackgroundTransparency = 0.2
ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 150, 200)
ToggleButton.BorderSizePixel = 0
ToggleButton.Image = "rbxassetid://18451381181" -- стилизованная аниме-катана
ToggleButton.ImageRectOffset = Vector2.new(0, 0)
ToggleButton.ImageRectSize = Vector2.new(100, 100)
ToggleButton.Parent = ScreenGui

-- Декоративные звёзды вокруг кнопки
for i = 1, 6 do
    local star = Instance.new("ImageLabel")
    star.Size = UDim2.new(0, 20, 0, 20)
    star.Position = UDim2.new(0.5 + math.sin(i * 60) * 0.8, 0, 0.5 + math.cos(i * 60) * 0.8, 0)
    star.BackgroundTransparency = 1
    star.Image = "rbxassetid://14528127356" -- блестящая звезда
    star.Parent = ToggleButton
end

-- Аниме-меню
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 260, 0, 320)
Frame.Position = UDim2.new(0.5, -130, 0.5, -160)
Frame.BackgroundColor3 = Color3.fromRGB(25, 15, 35)
Frame.BackgroundTransparency = 0.2
Frame.BorderSizePixel = 2
Frame.BorderColor3 = Color3.fromRGB(255, 100, 200)
Frame.Visible = false
Frame.Parent = ScreenGui

-- Заголовок меню (аниме-шрифт)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "✦ K A W A I I ✦"
Title.TextColor3 = Color3.fromRGB(255, 150, 220)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- Функция создания аниме-кнопок с градиентом
local function addAnimeToggle(text, setting, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 220, 0, 40)
    btn.Position = UDim2.new(0.5, -110, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(60, 30, 70)
    btn.BackgroundTransparency = 0.3
    btn.BorderSizePixel = 0
    btn.TextColor3 = Color3.fromRGB(255, 200, 240)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "🌸 " .. text .. ": " .. (Settings[setting] and "ON" or "OFF")
    btn.Parent = Frame
    btn.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        btn.Text = "🌸 " .. text .. ": " .. (Settings[setting] and "ON" or "OFF")
    end)
    -- Декоративный сакура-лепесток на кнопке
    local petal = Instance.new("ImageLabel")
    petal.Size = UDim2.new(0, 20, 0, 20)
    petal.Position = UDim2.new(1, -25, 0, 10)
    petal.BackgroundTransparency = 1
    petal.Image = "rbxassetid://14528127484"
    petal.Parent = btn
end

addAnimeToggle("Aimbot", "Aimbot", 50)
addAnimeToggle("ESP", "ESP", 95)
addAnimeToggle("No Recoil", "NoRecoil", 140)
addAnimeToggle("Fast Reload", "FastReload", 185)
addAnimeToggle("Auto Sprint", "AutoSprint", 230)

ToggleButton.MouseButton1Click:Connect(function()
    Frame.Visible = not Frame.Visible
end)

-- Aimbot (с аниме-трассером в виде искр)
if Settings.Aimbot then
    RunService.RenderStepped:Connect(function()
        local target, shortest = nil, Settings.FOV
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then

local pos, onScreen = Camera:WorldToViewportPoint(player.Character[Settings.AimPart].Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if dist < shortest then
                        shortest = dist
                        target = player
                    end
                end
            end
        end
        if target and Settings.Aimbot then
            local targetPos = target.Character[Settings.AimPart].Position
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, targetPos), Settings.Smoothness)
        end
    end)
end

-- ESP с аниме-эффектом (розовые линии)
if Settings.ESP then
    RunService.RenderStepped:Connect(function()
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local pos, onScreen = Camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
                if onScreen then
                    local espLine = Instance.new("LineHandleAdornment")
                    espLine.Color3 = Color3.fromRGB(255, 100, 200)
                    espLine.Thickness = 3
                    espLine.AlwaysOnTop = true
                    espLine.ZIndex = 10
                    espLine.Parent = player.Character
                    task.wait(0.1)
                    espLine:Destroy()
                end
            end
        end
    end)
end

-- No Recoil / Fast Reload (без изменений)
if Settings.NoRecoil or Settings.FastReload then
    LocalPlayer.CharacterAdded:Connect(function(char)
        char:WaitForChild("Humanoid").Equipped:Connect(function(tool)
            if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
                if Settings.NoRecoil then
                    tool.Handle.Recoil = 0
                end
                if Settings.FastReload then
                    local animator = char:FindFirstChild("Animator")
                    if animator then
                        for _, track in pairs(animator:GetPlayingAnimationTracks()) do
                            if track.AnimationId:match("reload") then
                                track:Stop()
                                track:Play(0.001)
                            end
                        end
                    end
                end
            end
        end)
    end)
end

-- Auto Sprint
if Settings.AutoSprint then
    LocalPlayer.CharacterAdded:Connect(function(char)
        local humanoid = char:WaitForChild("Humanoid")
        humanoid.WalkSpeed = humanoid.WalkSpeed * 1.5
        humanoid.AutoRotate = false
    end)
end

print("Аниме-скрипт загружен ♡ Нажми на катану для меню")
