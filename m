From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 03 Mar 2024 10:06:15 +0000
Message-ID: <291913.rc1510229607@nixpkgs.nixlore.dev>
In-Reply-To: <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1510229607
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -652,15 +653,6 @@ in
> [...]
> -      let dmConf = cfg.displayManager;
> -          noDmUsed = !(dmConf.gdm.enable
> -                    || dmConf.sddm.enable
> -                    || dmConf.xpra.enable
> -                    || dmConf.lightdm.enable);
> -      in mkIf (noDmUsed) (mkDefault false);
> -
>      hardware.opengl.enable = mkDefault true;

Should probably be moved to `displayManager` (or ideally an even more generic option). Same for XDG stuff, the inotify sysctls and the default target.
