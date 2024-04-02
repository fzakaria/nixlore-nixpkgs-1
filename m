From: "librephoenix" <librephoenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some displays not recognized anymore after update
Date: Tue, 02 Apr 2024 13:13:38 +0000
Message-ID: <299944.c2032008662@nixpkgs.nixlore.dev>
In-Reply-To: <299944@nixpkgs.nixlore.dev>
References: <299944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299944#issuecomment-2032008662
X-GitHub-Login: librephoenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this same issue on an Asus Rog Strix G15. I'm using Hyprland.

CPU: AMD Ryzen 9 5900HX
GPU: AMD Radeon RX 6800M

Also this if it's helpful:
```
[emmet@snowfire:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.8.0-zen1, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- channels(root): `"nixos-22.11"`
- channels(emmet): `"home-manager, nixpkgs"`
- nixpkgs: `/home/emmet/.nix-defexpr/channels/nixpkgs`
```

EDIT: My problem might be a separate issue (?) I finaly figured out that before the update, my graphics devices were registered as /dev/dri/card0 and /dev/dri/card1, but after updating, they are now /dev/dri/card1 and /dev/dri/card2.  I had hardcoded card0 and card1 into my Hyprland config per some old Hyprland wiki instructions, however now the Hyprland wiki has updated instructions: https://wiki.hyprland.org/Configuring/Multi-GPU/

I haven't tried the graphics device symlinking strategy specified in the Hyprland wiki, but switching from:
```
env = WLR_DRM_DEVICES,/dev/dri/card0:/dev/dri/card1
```
to:
```
env = WLR_DRM_DEVICES,/dev/dri/card2:/dev/dri/card1
```
was enough to fix it.

I imagine this would fix any similar issues on other wlr-based compositors, but I don't know if there's something similar for Xorg, and/or if this is part of the problem with Xorg systems as well.

Hope this helps anyone else with similar problems :)
