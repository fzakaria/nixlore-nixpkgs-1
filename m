From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Mon, 09 Dec 2024 18:57:40 +0000
Message-ID: <351002.rc1876517302@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1820439505@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1820439505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1876517302
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +92,46 @@ in
> [...]
> +        '';
> +      };
> +
> +      disable-zswap = lib.mkOption {
> +        default = true;
> +        type = lib.types.bool;
> +        description = ''
> +          When using zram-backed swap, it is unwise to have zswap enabled.

No, I thought we actually had an option for zswap already. If we don't, it's probably fine to not have an explicit warning here, and maybe add a note for the future if a proper zswap module is ever added.
