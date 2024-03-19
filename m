From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Tue, 19 Mar 2024 23:21:08 +0000
Message-ID: <291913.rc1531241694@nixpkgs.nixlore.dev>
In-Reply-To: <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.patch.476b8c276e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1531241694
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -234,20 +247,23 @@ in
> [...]
>            SDDM auto-login requires that services.xserver.displayManager.defaultSession is set.
>          '';
>        }
>      ];
>  
> -    services.xserver.displayManager.job.execCmd = "exec /run/current-system/sw/bin/sddm";
> +    services.displayManager = {
> +      enable = true;

we could possibly set `systemd.defaultUnit = "graphical.target"` when sddm is enabled.

Greetd does something similar, and this is also set when having xserver enabled that is set my the xserver module.

That would then also mean, that users sddm users could migrate to a non xserver config by just removing the `services.xserver.enable`.
