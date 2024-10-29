From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Tue, 29 Oct 2024 11:59:19 +0000
Message-ID: <351002.rc1820659706@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1820439505@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1820439505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1820659706
X-GitHub-Login: tamara-schmitz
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

In regards to zswap, I would like to quote from Archwiki:
> The difference compared to zram is that zswap works in conjunction with a swap device while zram with created swap on top of it is a swap device in RAM that does not require a backing swap device.

Maybe I should adjust the description of the zramSwap module too to make this more clear.
