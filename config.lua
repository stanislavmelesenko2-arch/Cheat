-- SKsoft_tel HUB
-- by StasKrutoy 

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
    Name = "SKsoft_tel HUB",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "by StasKrutoy",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "SKsoft_tel",
        FileName = "Config"
    }
})

-- Основные функции
local MainTab = Window:CreateTab("Главная")
local CombatTab = Window:CreateTab("Комбат")
local VisualTab = Window:CreateTab("Визуалы")
local PlayerTab = Window:CreateTab("Игрок")
local TeleportTab = Window:CreateTab("Телепорты")
local MiscTab = Window:CreateTab("Разное")

-- Функция Aimbot
local AimbotSection = CombatTab:CreateSection("Aimbot")
local AimbotToggle = CombatTab:CreateToggle({
    Name = "Включить Aimbot",
    CurrentValue = false,
    Flag = "AimbotToggle",
    Callback = function(Value)
        _G.AimbotEnabled = Value
    end
})

-- Функция Wallhack
local ESPSection = VisualTab:CreateSection("ESP")
local ESPToggle = VisualTab:CreateToggle({
    Name = "Включить ESP",
    CurrentValue = false,
    Flag = "ESPToggle",
    Callback = function(Value)
        _G.ESPEnabled = Value
    end
})

-- Функция полета
local FlightSection = PlayerTab:CreateSection("Полёт")
local FlightToggle = PlayerTab:CreateToggle({
    Name = "Включить полёт",
    CurrentValue = false,
    Flag = "FlightToggle",
    Callback = function(Value)
        _G.FlightEnabled = Value
    end
})

-- Функция скорости
local SpeedSection = PlayerTab:CreateSection("Скорость")
local SpeedSlider = PlayerTab:CreateSlider({
    Name = "Скорость движения",
    Range = {16, 100},
    Increment = 1,
    Suffix = "studs",
    CurrentValue = 16,
    Flag = "SpeedSlider",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

-- Функция прыжка
local JumpSection = PlayerTab:CreateSection("Прыжок")
local JumpSlider = PlayerTab:CreateSlider({
    Name = "Сила прыжка",
    Range = {50, 100},
    Increment = 1,
    Suffix = "studs",
    CurrentValue = 50,
    Flag = "JumpSlider",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
    end
})

-- Функция телепортации
local TeleportSection = TeleportTab:CreateSection("Телепорты")
local PlayersDropdown = TeleportTab:CreateDropdown({
    Name = "Телепорт к игроку",
    Options = {"Игрок 1", "Игрок 2"},
    CurrentOption = "Выберите",
    Flag = "PlayersDropdown",
    Callback = function(Option)
        -- Код телепортации
    end
})

-- Функция Noclip
local NoclipSection = MiscTab:CreateSection("Noclip")
local NoclipToggle = MiscTab:CreateToggle({
    Name = "Включить Noclip",
    CurrentValue = false,
    Flag = "NoclipToggle",
    Callback = function(Value)
        _G.NoclipEnabled = Value
    end
})

-- Функция сбора ресурсов
local AutoFarmSection = MiscTab:CreateSection("Авто-фарм")
local AutoFarmToggle = MiscTab:CreateToggle({
    Name = "Авто-фарм ресурсов",
    CurrentValue = false,
    Flag = "AutoFarmToggle",
    Callback = function(Value)
        _G.AutoFarmEnabled = Value
    end
})

Rayfield:LoadConfiguration()