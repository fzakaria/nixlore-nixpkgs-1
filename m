From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Mon, 15 Apr 2024 09:07:34 +0000
Message-ID: <302300.rc1565427215@nixpkgs.nixlore.dev>
In-Reply-To: <302300.rc1563967346@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.rc1563967346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1565427215
X-GitHub-Login: alois31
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

I don't know about zram, but for zswap at least the default is zsmalloc which should be even better.
