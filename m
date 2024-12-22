From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] config.boot.loader: Add timestampFormat
Date: Sun, 22 Dec 2024 12:11:25 +0000
Message-ID: <366958.rc1894908809@nixpkgs.nixlore.dev>
In-Reply-To: <366958.patch.883649bbb70e@nixpkgs.nixlore.dev>
References: <366958@nixpkgs.nixlore.dev> <366958.patch.883649bbb70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366958#discussion_r1894908809
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/loader.nix b/nixos/modules/system/boot/loader/loader.nix
> @@ -16,5 +16,14 @@ with lib;
>          Timeout (in seconds) until loader boots the default menu item. Use null if the loader menu should be displayed indefinitely.
>        '';
>      };
> +
> +    boot.loader.timestampFormat = mkOption {
> +      default = "%F";
> +      example = "%F %H:%M";
> +      type = types.nullOr types.str;

What happens if `null` is set ?
