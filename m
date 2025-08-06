From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noseyparker: fix cross, modernize
Date: Wed, 06 Aug 2025 09:56:55 +0000
Message-ID: <422064.rc2256643250@nixpkgs.nixlore.dev>
In-Reply-To: <422064.rc2187346915@nixpkgs.nixlore.dev>
References: <422064@nixpkgs.nixlore.dev> <422064.rc2187346915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422064#discussion_r2256643250
X-GitHub-Login: SFrijters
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

Ok, not sure what the best way is to get the path to the relevant file. The updated code works, but it looks a bit nasty.
