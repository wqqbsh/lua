--滚木最新力作
local P, R = game:GetService("Players"), game:GetService("ReplicatedStorage")
local L = require(R.Modules.Utilities.Util)
local lp = P.LocalPlayer
local main = lp:WaitForChild("PlayerGui"):WaitForChild("MainUI")
local NAME = { Slasher="杀手", c00lkidd="小孩", Noob="菜鸟", Shedletsky="谢德列茨基",
	Elliot="披萨", Guest1337="访客1337", TwoTime="两次", Sixer="访客666" }
local DEV = { PC="电脑", Mobile="手机", Console="主机", Tablet="平板" }
local function I(c,p,t) local o=Instance.new(c) for k,v in pairs(p) do o[k]=v end o.Parent=t return o end
local function V(o,k) local x=o and o:FindFirstChild(k) return x and x.Value end
local function n(x) return type(x)=="number" and tostring(math.floor(x)) or "N/A" end
local function T(s) s=math.floor(s or 0) return ("%d天%d时%d分%d秒"):format(s//86400, s%86400//3600, s%3600//60, s%60) end
local function lv(x) return L:CalculateLevelFromEXP(math.max(x or 0,0)) end

local function block(p)
	local pd, st = p.PlayerData, p.PlayerData.Stats
	local o = { "杀手等级" }
	for _, v in ipairs(pd.Purchased.Killers:GetChildren()) do
		if v.Value > 0 then local l,a,b = lv(v.Value); o[#o+1] = (NAME[v.Name] or v.Name).."  Lv."..l.."  "..a.."/"..b end
	end
	o[#o+1] = "幸存者等级"
	for _, v in ipairs(pd.Purchased.Survivors:GetChildren()) do
		if v.Value > 0 then local l,a,b = lv(v.Value); o[#o+1] = (NAME[v.Name] or v.Name).."  Lv."..l.."  "..a.."/"..b end
	end
	o[#o+1] = "玩家信息"
	o[#o+1] = "使用设备  "..(DEV[p:GetAttribute("Device")] or p:GetAttribute("Device") or "未知")
	o[#o+1] = "VIP  "..(pd.Purchased.Gamepasses:FindFirstChild("VIP") and "有" or "没有")
	o[#o+1] = "游戏时长  "..T(V(st.General,"TimePlayed"))
	o[#o+1] = "金钱数  "..n(V(st.Currency,"Money"))
    o[#o+1] = "充值钱数  "..n(V(st.Currency,"RbxSpent"))
	o[#o+1] = "游戏赚取  "..n(V(st.Currency,"NetWorth"))
	o[#o+1] = "击杀数  "..n(V(st.KillerStats,"Kills"))
	o[#o+1] = "幸存者胜利  "..n(V(st.SurvivorStats,"SurvivorWins"))
	o[#o+1] = "幸存者失败  "..n(V(st.SurvivorStats,"SurvivorLosses"))
	o[#o+1] = "杀手胜利  "..n(V(st.KillerStats,"KillerWins"))
	o[#o+1] = "杀手失败  "..n(V(st.KillerStats,"KillerLosses"))
    o[#o+1] = "[万圣节]糖果数  "..n(V(st.General,"GoldenCandyRounds"))
	o[#o+1] = "经验加成剩余时间  "..T(V(st.General,"EXPBoostTime"))
	o[#o+1] = "完成的地图任务次数  "..n(V(st.SurvivorStats,"ObjectivesCompleted"))
	return table.concat(o,"\n")
end

main.ChildAdded:Connect(function(o)
	if o.Name ~= "PlayerProfile" then return end
	task.wait(0.15)
	local side = o:FindFirstChild("SideFrame")
	local u = o:FindFirstChild("UsernameLabel", true)
	local p = u and P:FindFirstChild(u.Text:match("@([%w_]+)") or "")
	if not (side and p) or p == lp then return end
	side.Visible = true
	local b = side.BodyFrame
	b.ShowcaseSelectFrame.Visible = false
	b.BackgroundSelectFrame.Visible = false
	b.HeaderFrame.TextFrame.HeaderLabel.Text = "神秘信息"
	local s = I("ScrollingFrame",{Position=UDim2.new(0,10,0.20,0),Size=UDim2.new(1,-20,0.78,-6),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y},b)
	I("TextLabel",{Size=UDim2.new(1,-6,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=block(p),TextColor3=Color3.fromRGB(232,232,238),Font=Enum.Font.Gotham,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BackgroundTransparency=1},s)
end)
