From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noseyparker: fix cross, modernize
Date: Sat, 05 Jul 2025 14:51:56 +0000
Message-ID: <422064.rc2187346915@nixpkgs.nixlore.dev>
In-Reply-To: <422064.patch.c06a3245fdc2@nixpkgs.nixlore.dev>
References: <422064@nixpkgs.nixlore.dev> <422064.patch.c06a3245fdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422064#discussion_r2187346915
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
> @@ -44,13 +45,20 @@ rustPlatform.buildRustPackage rec {
>      cmake
>      pkg-config
>    ];
> +
> +  depsBuildBuild = [
> +    # Fix error: failed to run custom build command for `vectorscan-rs-sys v0.0.5`
> +    # Failed to get C++ compiler version: Os { code: 2, kind: NotFound, message: "No such file or directory" }
> +    buildPackages.stdenv.cc

Is this really the case? I feel like it's just searching for cxx without prefix.
