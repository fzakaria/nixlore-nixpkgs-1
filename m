From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sun, 08 Dec 2024 06:26:19 +0000
Message-ID: <362902.rc1874624856@nixpkgs.nixlore.dev>
In-Reply-To: <362902.rc1874564122@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.rc1874564122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874624856
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -220,6 +220,11 @@ in
>          default = true;
>          description = ''
>            Whether to start the X server automatically.
> +
> +          ::: {.note}
> +          If false, `systemd.defaultUnit = lib.mkForce "multi-user.target";`
> +          may need to be set for this option to take effect.

@philiptaron In release-23.11 xserver.nix handled the logic for setting graphic.target based only on the autorun value:
https://github.com/NixOS/nixpkgs/blob/7144d6241f02d171d25fba3edeaf15e0f2592105/nixos/modules/services/x11/xserver.nix#L752
This logic was moved to graphical-desktop.nix in release-24.05 which also checks if displayManager enable is set.  The current logic checks if either is true, but does not take into account if autorun is false.
https://github.com/NixOS/nixpkgs/blob/bde883b11ec0c83cb9c7327e4d12cd189c354fed/nixos/modules/services/misc/graphical-desktop.nix#L64

We could change the logic to only work if autorun is not false with:
```nix
systemd.defaultUnit = lib.mkIf (xcfg.autorun != false && (xcfg.autorun || dmcfg.enable)) "graphical.target";
```
updating graphical-desktop.nix this way makes it so defaultUnit is not set to graphical.target if autorun is set to false.

Let me know if you prefer this approach and I can either open a new PR or submit the change here granted @SuperSandro2000 does not see any conflicts
