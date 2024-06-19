From: "shiryel" <shiryel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Wed, 19 Jun 2024 19:39:10 +0000
Message-ID: <320737.rc1646630333@nixpkgs.nixlore.dev>
In-Reply-To: <320737.rc1644193788@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev> <320737.rc1644193788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#discussion_r1646630333
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -63,7 +63,7 @@ in
>  
>        systemd = lib.mkIf cfg.systemd.setPath.enable {
>          user.extraConfig = ''
> -          DefaultEnvironment="PATH=$PATH:/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin:/run/wrappers/bin"
> +          DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"

Just to let you guys know, Hyprland already has integration with systemd and dbus by default, see: https://github.com/hyprwm/Hyprland/blob/c1e21719a2fff2fa9549f00053ac40173da54af9/src/config/ConfigManager.cpp#L1288

And for me, using flatpak with `xdg.portal.xdgOpenUsePortal = true;` and `programs.hyprland.systemd.setPath.enable = false;`, Discord can open links on Firefox and invite links also work from Firefox to the Discord client. But maybe other configs can be affecting this issue, I'm not sure.
