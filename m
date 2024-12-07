From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sat, 07 Dec 2024 22:43:17 +0000
Message-ID: <362902.rc1874575361@nixpkgs.nixlore.dev>
In-Reply-To: <362902.rc1874564122@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.rc1874564122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874575361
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

I believe ```services.displayManager.enable``` is already set to true by default when xserver is enabled.
https://github.com/NixOS/nixpkgs/blob/7c9fb83bf56535f6f6897066b9eece58be7e4c93/nixos/modules/services/x11/xserver.nix#L644
Therefore adding ```services.displayManager.enable = true``` manually to ```configuration.nix``` in itself doesn't have any effect in causing ```services.xserver.autorun = false``` to behave as it should since it is already set, yet ```autorun = false``` continues to not work.
