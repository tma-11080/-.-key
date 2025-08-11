local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "Key System",
    LoadingTitle = "Key Authentication",
    LoadingSubtitle = "Please enter your key",
    ConfigurationSaving = {
        Enabled = false
    }
})

local keyTab = Window:CreateTab("Key", 74521750290358)

local InputKey = ""
local CorrectKey = "Nexora1107" -- 固定キー

keyTab:CreateInput({
    Name = "Enter Key",
    PlaceholderText = "Enter your key here",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        InputKey = Text
    end,
})

keyTab:CreateButton({
    Name = "Submit Key",
    Callback = function()
        if InputKey == CorrectKey then
            Rayfield:Notify({
                Title = "Success",
                Content = "Key accepted. Loading script...",
                Duration = 5
            })
            loadstring(game:HttpGet("https://raw.githubusercontent.com/tma-11080/-.-/refs/heads/main/loader.luau"))()
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Invalid key. Please try again.",
                Duration = 5
            })
        end
    end,
})

keyはNexora1107
