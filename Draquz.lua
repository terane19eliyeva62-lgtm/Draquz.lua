--==================================================================
--  TSB PREMIUM MENYU  |  Key: RMOD57
--  The Strongest Battlegrounds - Azərbaycan dilində idarəetmə
--==================================================================

if game.PlaceId ~= 10449761463 then
    warn("[TSB] Bu skript yalnız TSB oyununda işləyir!")
end

-- Xidmətlər
local Players            = game:GetService("Players")
local RunService         = game:GetService("RunService")
local UserInputService   = game:GetService("UserInputService")
local TweenService       = game:GetService("TweenService")
local VirtualUser        = game:GetService("VirtualUser")
local HttpService        = game:GetService("HttpService")

local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

--==================================================================
--  KÖMƏKÇİ FUNKSİYALAR
--==================================================================
local function getChar()
    return LP.Character or LP.CharacterAdded:Wait()
end

local function getHRP()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

--==================================================================
--  VAHİDLƏR (FLAGS)
--==================================================================
local Flags = {
    AutoFarm        = false,
    AutoKill        = false,
    AutoMoney       = false,
    AutoXP          = false,
    AutoReward      = false,
    AutoQuest       = false,
    AutoFight       = false,
    AutoBoss        = false,
    AutoLevelUp     = false,
    FarmSpeed       = 1,
    FarmDistance    = 25,
    Fly             = false,
    AimAssist       = false,
    ESP             = false,
    Speed           = 16,
    JumpPower       = 50,
}

--==================================================================
--  GUI YARADILMASI
--==================================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TSB_Premium_Menu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

--  Əsas pəncərə (böyük, yumru, qara)
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 360, 0, 560)
Main.Position = UDim2.new(0.5, -180, 0.5, -280)
Main.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 22)
MainCorner.Parent = Main

--  Rainbow RGB kənar (UIStroke + gradient)
local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 3
Stroke.Color = Color3.fromRGB(0, 255, 255)
Stroke.Parent = Main

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(0, 80, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 255)),
})
Gradient.Rotation = 0
Gradient.Parent = Stroke

--  RGB animasiya
task.spawn(function()
    while ScreenGui.Parent do
        Gradient.Rotation = (Gradient.Rotation + 0.6) % 360
        task.wait(0.02)
    end
end)

--  Başlıq çubuğu
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -110, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "TSB  PREMİUM  MENYU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

--  Kiçilt / Bağla düymələri
local function makeTopBtn(txt, pos, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 30, 0, 30)
    b.Position = pos
    b.BackgroundColor3 = color
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.AutoButtonColor = true
    b.BorderSizePixel = 0
    b.Parent = TitleBar
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

local BtnMin   = makeTopBtn("–", UDim2.new(1, -72, 0, 6), Color3.fromRGB(240, 180, 0))
local BtnClose = makeTopBtn("×", UDim2.new(1, -36, 0, 6), Color3.fromRGB(220, 40, 40))

--  Kiçiltmə / bağlama
local minimized = false
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 55, 0, 55)
MinBtn.Position = UDim2.new(0, 20, 0, 100)
MinBtn.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
MinBtn.Text = "TSB"
MinBtn.TextColor3 = Color3.fromRGB(0, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
MinBtn.Visible = false
MinBtn.Active = true
MinBtn.Draggable = true
MinBtn.Parent = ScreenGui
local mc = Instance.new("UICorner"); mc.CornerRadius = UDim.new(0, 14); mc.Parent = MinBtn

BtnMin.MouseButton1Click:Connect(function()
    minimized = true
    Main.Visible = false
    MinBtn.Visible = true
end)
MinBtn.MouseButton1Click:Connect(function()
    minimized = false
    Main.Visible = true
    MinBtn.Visible = false
end)
BtnClose.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

--==================================================================
--  RGB KVADRAT BÖLMƏ
--==================================================================
local RGBBox = Instance.new("Frame")
RGBBox.Size = UDim2.new(1, -24, 0, 90)
RGBBox.Position = UDim2.new(0, 12, 0, 52)
RGBBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
RGBBox.BorderSizePixel = 0
RGBBox.Parent = Main

local RGBBoxCorner = Instance.new("UICorner")
RGBBoxCorner.CornerRadius = UDim.new(0, 14)
RGBBoxCorner.Parent = RGBBox

local RGBBoxStroke = Instance.new("UIStroke")
RGBBoxStroke.Thickness = 2
RGBBoxStroke.Parent = RGBBox

local RGBGrad = Instance.new("UIGradient")
RGBGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 255)),
})
RGBGrad.Rotation = 0
RGBGrad.Parent = RGBBoxStroke

task.spawn(function()
    while RGBBox.Parent do
        RGBGrad.Rotation = (RGBGrad.Rotation + 1.5) % 360
        task.wait(0.03)
    end
end)

local RGBText = Instance.new("TextLabel")
RGBText.Size = UDim2.new(1, -10, 1, 0)
RGBText.BackgroundTransparency = 1
RGBText.Text = "AVTOMATİK FARM AKTİV"
RGBText.TextColor3 = Color3.fromRGB(255, 255, 255)
RGBText.Font = Enum.Font.GothamBold
RGBText.TextSize = 18
RGBText.Parent = RGBBox

task.spawn(function()
    local blink = true
    while RGBBox.Parent do
        RGBText.TextColor3 = blink and Color3.fromRGB(255,255,255) or Color3.fromRGB(180,220,255)
        blink = not blink
        task.wait(0.5)
    end
end)

--==================================================================
--  SCROLL FRAME – SEÇİMLƏR
--==================================================================
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -24, 1, -155)
Scroll.Position = UDim2.new(0, 12, 0, 148)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.Parent = Main

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 8)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = Scroll

local UIPad = Instance.new("UIPadding")
UIPad.PaddingTop = UDim.new(0, 6)
UIPad.PaddingBottom = UDim.new(0, 6)
UIPad.Parent = Scroll

--  Düymə / toggle yaradıcı
local function makeButton(text, isToggle, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 44)
    Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    Btn.Text = ""
    Btn.AutoButtonColor = false
    Btn.BorderSizePixel = 0
    Btn.Parent = Scroll

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = Btn

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.5
    stroke.Color = Color3.fromRGB(0, 200, 255)
    stroke.Parent = Btn

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -60, 1, 0)
    Lbl.Position = UDim2.new(0, 14, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = text
    Lbl.TextColor3 = Color3.fromRGB(235, 235, 235)
    Lbl.Font = Enum.Font.GothamMedium
    Lbl.TextSize = 15
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Btn

    local state = false

    if isToggle then
        local Indicator = Instance.new("Frame")
        Indicator.Size = UDim2.new(0, 40, 0, 22)
        Indicator.Position = UDim2.new(1, -52, 0.5, -11)
        Indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        Indicator.BorderSizePixel = 0
        Indicator.Parent = Btn
        local ic = Instance.new("UICorner"); ic.CornerRadius = UDim.new(1, 0); ic.Parent = Indicator

        local Knob = Instance.new("Frame")
        Knob.Size = UDim2.new(0, 18, 0, 18)
        Knob.Position = UDim2.new(0, 2, 0.5, -9)
        Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Knob.BorderSizePixel = 0
        Knob.Parent = Indicator
        local kc = Instance.new("UICorner"); kc.CornerRadius = UDim.new(1, 0); kc.Parent = Knob

        Btn.MouseButton1Click:Connect(function()
            state = not state
            TweenService:Create(Knob, TweenInfo.new(0.18), {
                Position = state and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
            }):Play()
            TweenService:Create(Indicator, TweenInfo.new(0.18), {
                BackgroundColor3 = state and Color3.fromRGB(0, 180, 120) or Color3.fromRGB(40, 40, 40)
            }):Play()
            if callback then callback(state) end
        end)
    else
        Btn.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)
    end

    return Btn
end

--  Slider yaradıcı (Farm sürəti / məsafəsi / sürət / tullanma)
local function makeSlider(text, minV, maxV, defaultV, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 62)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    Frame.BorderSizePixel = 0
    Frame.Parent = Scroll
    local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 12); fc.Parent = Frame
    local fs = Instance.new("UIStroke"); fs.Thickness = 1.5; fs.Color = Color3.fromRGB(180, 0, 255); fs.Parent = Frame

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -20, 0, 22)
    Lbl.Position = UDim2.new(0, 12, 0, 6)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = text .. ":  " .. defaultV
    Lbl.TextColor3 = Color3.fromRGB(235, 235, 235)
    Lbl.Font = Enum.Font.GothamMedium
    Lbl.TextSize = 14
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Frame

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -24, 0, 10)
    Bar.Position = UDim2.new(0, 12, 0, 36)
    Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Bar.BorderSizePixel = 0
    Bar.Parent = Frame
    local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(1, 0); bc.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((defaultV - minV) / (maxV - minV), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    local fillc = Instance.new("UICorner"); fillc.CornerRadius = UDim.new(1, 0); fillc.Parent = Fill

    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 1, 0)
    Btn.BackgroundTransparency = 1
    Btn.Text = ""
    Btn.Parent = Bar

    local sliding = false
    local function setVal(x)
        local rel = math.clamp((x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(rel * (maxV - minV) + minV)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        Lbl.Text = text .. ":  " .. v
        callback(v)
    end

    Btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            setVal(i.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if sliding and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            setVal(i.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = false
        end
    end)
end

--==================================================================
--  AVTOMATİK FARM BÖLMƏSİ
--==================================================================
local FarmStatus = Instance.new("TextLabel")
FarmStatus.Size = UDim2.new(1, 0, 0, 34)
FarmStatus.BackgroundTransparency = 1
FarmStatus.Text = "── AVTOMATİK FARM ──"
FarmStatus.TextColor3 = Color3.fromRGB(0, 220, 255)
FarmStatus.Font = Enum.Font.GothamBold
FarmStatus.TextSize = 16
FarmStatus.Parent = Scroll

makeButton("Avtomatik Farm – Aç / Bağla",     true, function(s) Flags.AutoFarm   = s end)
makeButton("Avtomatik Düşmən Məğlub Et",     true, function(s) Flags.AutoKill   = s end)
makeButton("Avtomatik Pul Topla",            true, function(s) Flags.AutoMoney  = s end)
makeButton("Avtomatik XP Topla",             true, function(s) Flags.AutoXP     = s end)
makeButton("Avtomatik Mükafat Topla",        true, function(s) Flags.AutoReward = s end)
makeButton("Avtomatik Tapşırıq Yerinə Yetir",true, function(s) Flags.AutoQuest  = s end)
makeButton("Avtomatik Döyüş",                true, function(s) Flags.AutoFight  = s end)
makeButton("Avtomatik Boss Döyüşü",          true, function(s) Flags.AutoBoss   = s end)
makeButton("Avtomatik Səviyyə Artır",        true, function(s) Flags.AutoLevelUp= s end)

makeSlider("Farm Sürəti",    1, 10, 1,  function(v) Flags.FarmSpeed    = v end)
makeSlider("Farm Məsafəsi",  5, 60, 25, function(v) Flags.FarmDistance = v end)

--  Avtomatik Farm Ayarları
makeButton("Avtomatik Farm Ayarları", false, function()
    -- bütün farm funksiyalarını söndür
    Flags.AutoFarm, Flags.AutoKill, Flags.AutoMoney, Flags.AutoXP = false, false, false, false
    Flags.AutoReward, Flags.AutoQuest, Flags.AutoFight, Flags.AutoBoss = false, false, false, false
    Flags.AutoLevelUp = false
    for _, b in ipairs(Scroll:GetChildren()) do
        if b:IsA("TextButton") then
            local ind = b:FindFirstChildWhichIsA("Frame")
            if ind then
                local knob = ind:FindFirstChildWhichIsA("Frame")
                if knob then
                    knob.Position = UDim2.new(0, 2, 0.5, -9)
                    ind.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                end
            end
        end
    end
    Flags.FarmSpeed, Flags.FarmDistance = 1, 25
end)

--==================================================================
--  ƏLAVƏ BÖLMƏLƏR
--==================================================================
local ExtraTitle = Instance.new("TextLabel")
ExtraTitle.Size = UDim2.new(1, 0, 0, 34)
ExtraTitle.BackgroundTransparency = 1
ExtraTitle.Text = "── ƏLAVƏ BÖLMƏLƏR ──"
ExtraTitle.TextColor3 = Color3.fromRGB(255, 100, 255)
ExtraTitle.Font = Enum.Font.GothamBold
ExtraTitle.TextSize = 16
ExtraTitle.Parent = Scroll

makeButton("Uçuş (Fly)",                true, function(s) Flags.Fly = s end)
makeButton("Nişanalma Köməkçisi (Aim)", true, function(s) Flags.AimAssist = s end)
makeButton("ESP – Oyunçuları Görmə",   true, function(s) Flags.ESP = s end)
makeSlider("Sürət (Speed)",       16, 250, 16, function(v) Flags.Speed     = v end)
makeSlider("Tullanma Gücü",       50, 400, 50, function(v) Flags.JumpPower = v end)

--  Scroll ölçüsü avtomatik yenilə
local function updateCanvas()
    Scroll.CanvasSize = UDim2.new(0, 0, 0, UIList.AbsoluteContentSize.Y + 12)
end
UIList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)

--==================================================================
--  REAL İŞLƏYƏN MEXANİZMLƏR
--==================================================================

--  Sürət / Tullanma gücü
RunService.Heartbeat:Connect(function()
    local hum = getHum()
    if hum then
        hum.WalkSpeed = Flags.Speed
        hum.JumpPower = Flags.JumpPower
        hum.UseJumpPower = true
    end
end)

--  Düşmən tapma (server-in adını və ya insanları axtar)
local function nearestPlayer(maxDist)
    local hrp = getHRP()
    if not hrp then return nil, math.huge end
    local best, bestD = nil, maxDist or math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local ohrp = p.Character:FindFirstChild("HumanoidRootPart")
            local ohum = p.Character:FindFirstChildOfClass("Humanoid")
            if ohrp and ohum and ohum.Health > 0 then
                local d = (hrp.Position - ohrp.Position).Magnitude
                if d < bestD then
                    best, bestD = p, d
                end
            end
        end
    end
    return best, bestD
end

--  Avtomatik Döyüş / Düşmən məğlub et / Boss
local function attackNearest()
    local target = nearestPlayer(500)
    if not target then return end
    local hrp = getHRP()
    local thrp = target.Character:FindFirstChild("HumanoidRootPart")
    if hrp and thrp then
        hrp.CFrame = CFrame.new(thrp.Position + Vector3.new(0, 0, 3))
        -- LMB zərbələri
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new())
    end
end

--  Avtomatik pul / XP / mükafat / tapşırıq – oyundakı proximity prompt-ları avtomatik işə sal
local function triggerPrompts()
    local hrp = getHRP()
    if not hrp then return end
    for _, g in ipairs(workspace:GetDescendants()) do
        if g:IsA("ProximityPrompt") and g.Enabled and g.Parent then
            local pp = g.Parent:IsA("BasePart") and g.Parent or (g.Parent:FindFirstChildWhichIsA("BasePart"))
            if pp and (pp.Position - hrp.Position).Magnitude <= Flags.FarmDistance then
                fireproximityprompt(g)
            end
        end
    end
end

--  Avtomatik farm dövrü (task.spawn ilə)
task.spawn(function()
    while ScreenGui.Parent do
        local spd = math.max(0.1, 1.6 - (Flags.FarmSpeed * 0.12))

        if Flags.AutoFarm or Flags.AutoKill or Flags.AutoFight
           or Flags.AutoBoss or Flags.AutoLevelUp then
            pcall(attackNearest)
        end

        if Flags.AutoMoney or Flags.AutoXP or Flags.AutoReward or Flags.AutoQuest
           or Flags.AutoFarm then
            pcall(triggerPrompts)
        end

        task.wait(spd)
    end
end)

--  UÇUŞ (Fly)
local flyBV = nil
local flyBG = nil
local flyConn = nil
local flyBody = nil
RunService.Heartbeat:Connect(function()
    if Flags.Fly then
        local hrp = getHRP()
        if not hrp then return end
        if not flyBV or flyBV.Parent ~= hrp then
            if flyConn then flyConn:Disconnect() end
            local bv = Instance.new("BodyVelocity")
            bv.Name = "TSB_Fly"
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Velocity = Vector3.zero
            bv.Parent = hrp
            flyBV = bv

            flyConn = RunService.RenderStepped:Connect(function()
                local cam = workspace.CurrentCamera
                local dir = Vector3.zero
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
                bv.Velocity = dir * (Flags.Speed * 3)
            end)
        end
    else
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyConn then flyConn:Disconnect(); flyConn = nil end
    end
end)

--  ESP – Oyunçuları Görmə
local espTable = {}
local function makeESP(p)
    if p == LP or not p.Character then return end
    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bill = Instance.new("BillboardGui")
    bill.Name = "TSB_ESP"
    bill.Adornee = hrp
    bill.Size = UDim2.new(0, 120, 0, 40)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Parent = hrp

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = p.Name
    lbl.TextColor3 = Color3.fromRGB(255, 60, 60)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 14
    lbl.TextStrokeTransparency = 0
    lbl.Parent = bill

    espTable[p] = bill
end

local function clearESP()
    for p, b in pairs(espTable) do
        if b and b.Parent then b:Destroy() end
        espTable[p] = nil
    end
end

RunService.Heartbeat:Connect(function()
    if Flags.ESP then
        for _, p in ipairs(Players:GetPlayers()) do
            if not espTable[p] and p.Character then
                makeESP(p)
            end
        end
    else
        if next(espTable) then clearESP() end
    end
end)

--  Nişanalma Köməkçisi (Aim Assist)
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if Flags.AimAssist and (input.KeyCode == Enum.KeyCode.Q or input.UserInputType == Enum.UserInputType.MouseButton2) then
        local target, dist = nearestPlayer(200)
        if target then
            local cam = workspace.CurrentCamera
            local thrp = target.Character:FindFirstChild("HumanoidRootPart")
            if thrp then
                cam.CFrame = CFrame.new(cam.CFrame.Position, thrp.Position)
            end
        end
    end
end)

--==================================================================
--  MOBİL TOXUNMA – menyu sürüşdürmə artıq Active/Draggable ilə
--==================================================================
Main.Active = true
Main.Draggable = true

--  Yekun
print("[TSB PREMİUM MENYU] Key: RMOD57 yükləndi!")
