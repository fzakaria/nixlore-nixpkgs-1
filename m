From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: add darwin support
Date: Wed, 05 Jun 2024 22:27:13 +0000
Message-ID: <313397.rc1628508130@nixpkgs.nixlore.dev>
In-Reply-To: <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
References: <313397@nixpkgs.nixlore.dev> <313397.patch.9be52e31b7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313397#discussion_r1628508130
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -79,42 +81,61 @@ buildNpmPackage rec {
> [...]
>  
>    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
>  
> +  # Fix error: no member named 'aligned_alloc' in the global namespace
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (
> +    stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11.0"
> +  ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
> +

I added this instead of doing `overrideSDK` since this requires less overriding.
