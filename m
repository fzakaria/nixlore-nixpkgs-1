From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Mon, 20 Jan 2025 07:43:32 +0000
Message-ID: <375186.rc1921926417@nixpkgs.nixlore.dev>
In-Reply-To: <375186.rc1921901254@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev> <375186.rc1921901254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#discussion_r1921926417
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6584,10 +6584,9 @@ self: super: with self; {
> [...]
>    jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
>  
> -  jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
> -    # Some platforms don't have `cudaSupport` defined, hence the need for 'or false'.
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib {
>      inherit (pkgs.config) cudaSupport;
> -    IOKit = pkgs.darwin.apple_sdk_11_0.IOKit;
> +    inherit (pkgs.darwin.apple_sdk_11_0) IOKit;

Opened https://github.com/NixOS/nixpkgs/pull/375269.
