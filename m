From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Fri, 13 Dec 2024 09:56:40 +0000
Message-ID: <362902.c2541032437@nixpkgs.nixlore.dev>
In-Reply-To: <362902@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#issuecomment-2541032437
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 - I've been testing this using the suggested 
```systemd.defaultUnit = lib.mkIf (!xcfg.autorun && (xcfg.autorun || dmcfg.enable)) "graphical.target";``` 
instead of 
```systemd.defaultUnit = lib.mkIf (xcfg.autorun != false && (xcfg.autorun || dmcfg.enable)) "graphical.target";``` 
and not getting the result we're after.

Using the following code:
```systemd.defaultUnit = lib.mkIf (!xcfg.autorun && (xcfg.autorun || dmcfg.enable)) "graphical.target";```

```services.xserver.autorun = true:```
results in:
```bash
root# nixos-option systemd.defaultUnit
Value:              
"multi-user.target" 
                    
Default:            
"multi-user.target" 

Declared by:                                                      
[ "/home/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix" ]   
                                                                  
Defined by:                                                       
[ "/home/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix" ]   

```
the above should evaluate to graphical.target in this case because autorun is true.  autorun = true is also the default so using suggested change stops displayManager from running automatically unless ```autorun = false```, opposite of what should happen.

The goal of getting xserver.autorun to work as it did originally is for when ```xserver.autorun = false``` we get ```systemd.defaultUnit = multi-user.target```, using the suggested code we get the opposite:

```services.xserver.autorun = false;```
```bash
root# nixos-option systemd.defaultUnit
Value:              
"graphical.target"  
                    
Default:            
"multi-user.target"
 
Declared by:                                                                
[ "/home/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix" ]             
                                                                            
Defined by:                                                                 
[ "/home/nixos/nixpkgs/nixos/modules/services/misc/graphical-desktop.nix" ] 
```
My initial suggested fix of using:
```systemd.defaultUnit = lib.mkIf (xcfg.autorun != false && (xcfg.autorun || dmcfg.enable)) "graphical.target";```
is intended to preserve the original behavior of ```xserver.autorun = false``` while including the updates made with the release of ```graphical-desktop.nix```.

The first part, checking for ```xfcg.autorun != false``` acts as an override - if autorun is explicitly set to false, we never set ```graphical.target```. 
The second part, ```(xcfg.autorun || dmcfg.enable)``` preserves the original logic of ```graphical-desktop.nix``` for when ```xserver.autorun``` is not set to false, which is the default for xserver atleast.

***

I want to note that while my fix appears to correctly restore the ```xserver.autorun``` behavior, you're suggesting an alternative approach which in my testing gives the opposite of intended effect.  This makes me wonder if I'm missing something about how ```graphical-desktop.nix``` is intended to support additional display servers such as Wayland, and I suspect you and I may be approaching this from different contexts? 

Could you help me understand what considerations for other display servers I might be missing that cause for 
```systemd.defaultUnit = lib.mkIf (xcfg.autorun != false && (xcfg.autorun || dmcfg.enable)) "graphical.target"```
not to be an acceptable fix?
