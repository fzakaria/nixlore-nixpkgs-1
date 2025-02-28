From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Fri, 28 Feb 2025 00:38:54 +0000
Message-ID: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday after running the usual `sudo nixos-rebuild switch --upgrade`, my machine hangs on bootup like forever, with the last message being `Started session c1 of User sddm`. 
![Image](https://github.com/user-attachments/assets/b42cf018-a9c1-41f6-ad09-79523681df4d)

I'm using Hyprland but at this point it hasn't even reached that step yet, IMHO. Relative configs:
`configuration.nix`:
```
services.displayManager.sddm.enable = true;

services.displayManager.sddm.wayland.enable = true;
  programs.uwsm = {
    enable = true;
    waylandCompositors = {
      hyprland = {
        prettyName = "Hyprland";
        comment = "Hyprland compositor managed by UWSM";
        binPath = "/run/current-system/sw/bin/Hyprland";
      };
    };
  };
  programs.hyprland.withUWSM = true;
  programs.hyprland.enable = true;

```

I'm running `nixos-unstable`. Recently switched from qt5 to qt6 if that matters at all. Also recently switched to Hyprland. 

Any help would be much appreciated!

EDIT:
I tried to look for suspicious things in `journalctl` but I'm not very good at this so didn't find anything interesting. If you have any ideas on how to troubleshoot, please let me know as well. Thanks.

I suspect it is because `sddm` has some compatibility issues with the latest kernel or something but I'm unsure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385679
