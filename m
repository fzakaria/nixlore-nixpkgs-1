From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sat, 13 Apr 2024 11:52:28 +0000
Message-ID: <302300.rc1563977155@nixpkgs.nixlore.dev>
In-Reply-To: <302300.rc1563967346@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.rc1563967346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1563977155
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -868,11 +868,13 @@ let
> [...]
> -      ZBUD           = option yes;
> +      ZRAM                          = module;
> +      ZRAM_WRITEBACK                = option yes;
> +      ZRAM_DEF_COMP_ZSTD            = whenAtLeast "5.11" yes;
> +      ZSWAP                         = option yes;
> +      ZSWAP_COMPRESSOR_DEFAULT_ZSTD = whenAtLeast "5.7" yes;
> +      ZPOOL                         = yes;
> +      ZBUD                          = option yes;

Hm, we should enable that.
