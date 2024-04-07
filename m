From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sun, 07 Apr 2024 18:43:00 +0000
Message-ID: <302300.rc1555028278@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1555028278
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -868,11 +868,12 @@ let
> [...]
> -      ZRAM           = module;
> -      ZRAM_WRITEBACK = option yes;
> -      ZSWAP          = option yes;
> -      ZPOOL          = yes;
> -      ZBUD           = option yes;
> +      ZRAM               = module;
> +      ZRAM_WRITEBACK     = option yes;
> +      ZRAM_DEF_COMP_ZSTD = whenAtLeast "5.11" yes;

```suggestion
      ZRAM_DEF_COMP_ZSTD = whenAtLeast "5.11" yes;
      ZSWAP_COMPRESSOR_DEFAULT_ZSTD = whenAtLeast "5.19" yes;
```
If you select `zstd` as the default compressor for Zram, perhaps you should do the same for Zswap (for the sake of consistency).
