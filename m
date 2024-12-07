From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sat, 07 Dec 2024 21:06:24 +0000
Message-ID: <362902.rc1874564122@nixpkgs.nixlore.dev>
In-Reply-To: <362902.patch.7648a005b1d4@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.patch.7648a005b1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874564122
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

I don't know if this makes too much sense to me. Even after reading the linked issue, I don't really get it. 

Is this the scenario?

1. Set `services.xserver.enable = true`
2. Set `services.xserver.autorun = false`
3. See the X server start anyway?
