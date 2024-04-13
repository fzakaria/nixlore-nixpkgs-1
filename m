From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sat, 13 Apr 2024 11:28:50 +0000
Message-ID: <302300.rc1563967346@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.378177d2693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1563967346
X-GitHub-Login: aviallon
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

```suggestion
      Z3FOLD                          = option yes;
```
Forgot to mention, but I frequently get >3x compression ratios with Zstandard compressed `zram` or `zswap`.
Wich means `ZBUD` (limited to 2x compression ratios) is a bottleneck.

Also, I just discovered [`ZRAM_MULTI_COMP`](https://www.kernel.org/doc/html/latest/admin-guide/blockdev/zram.html#recompression), which is super cool.
