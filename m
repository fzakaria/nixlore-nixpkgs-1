From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sat, 07 Dec 2024 21:33:01 +0000
Message-ID: <362902.rc1874567122@nixpkgs.nixlore.dev>
In-Reply-To: <362902.rc1874564122@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.rc1874564122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874567122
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

@philiptaron Yes that is correct.  When first booting or enabling a configuration that has services.xserver.autorun = false, the xserver runs anyway as if it was set to true.  Manually setting systemd.defaultUnit = lib.mkForce "multi-user.target" will cause the autorun = false setting to work as expected, and it won't run until started manually with "systemctl start display-manager"
