From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sat, 07 Dec 2024 22:08:14 +0000
Message-ID: <362902.rc1874571409@nixpkgs.nixlore.dev>
In-Reply-To: <362902.rc1874564122@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.rc1874564122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874571409
X-GitHub-Login: philiptaron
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

I see; it's this line that's "at fault" and that this documentation is trying to point at.

https://github.com/NixOS/nixpkgs/blob/bc4d5823e485c6ab32830cf89fceacd5afb1c5d3/nixos/modules/services/misc/graphical-desktop.nix#L64

In particular, it's `dmcfg.enable` or `services.displayManager.enable` that's causing this auto-start behavior. That module is over in [`nixos/modules/services/display-managers/default.nix`](https://github.com/NixOS/nixpkgs/blob/bc4d5823e485c6ab32830cf89fceacd5afb1c5d3/nixos/modules/services/display-managers/default.nix#L36).

Instead of changing the target, is the right thing to do here to guide to the `services.displayManager.enable` configuration also?
