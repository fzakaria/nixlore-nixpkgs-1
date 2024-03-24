From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Sun, 24 Mar 2024 16:12:46 +0000
Message-ID: <291913.rc1536853622@nixpkgs.nixlore.dev>
In-Reply-To: <291913.rc1531241694@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev> <291913.rc1531241694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#discussion_r1536853622
X-GitHub-Login: SuperSandro2000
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

Fixed in [`6ef35e8` (#291913)](https://github.com/NixOS/nixpkgs/pull/291913/commits/6ef35e8e4d4323c31db1c7f11e00d676cf6edb36)
