local ReplicatedStorage = game:GetService("ReplicatedStorage")
local dupeEvent = ReplicatedStorage:WaitForChild("DupeEvent")

local player = game.Players.LocalPlayer
local function createDupeButton()
    local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
    local button = Instance.new("TextButton", screenGui)
    button.Size = UDim2.new(0, 100, 0, 50)
    button.Position = UDim2.new(0, 10, 0, 10)
    button.Text = "Dupe"
    button.Visible = false -- Solo visible cuando tienes una mascota en la mano

    -- Función para detectar si tienes una mascota en la mano
    local function checkForMascot()
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local rightHand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
            if rightHand then
                local mascotInHand = rightHand:FindFirstChild("Mascot") -- Asume que la mascota se llama "Mascot" y está en la mano
                if mascotInHand then
                    button.Visible = true
                else
                    button.Visible = false
                end
            end
        end
    end

    -- Revisa continuamente
    while true do
        checkForMascot()
        wait(1)
    end

    -- Evento al pulsar el botón
    button.MouseButton1Click: function()
        -- Enviar evento al servidor para duplicar
        local mascotName = "Headless Horseman" -- Cambia esto por el nombre real de la mascota
        dupeEvent:FireServer(mascotName)
    end
end

createDupeButton()
