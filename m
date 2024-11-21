From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Thu, 21 Nov 2024 23:55:14 +0000
Message-ID: <357113.rc1853097242@nixpkgs.nixlore.dev>
In-Reply-To: <357113.rc1853091532@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.rc1853091532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853097242
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -1,19 +1,18 @@
> [...]
> -  python3Packages,
>    rustPlatform,
>    versionCheckHook,
>    nix-update-script,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +stdenv.mkDerivation rec {

> Why not rustPlatform.buildRustPackage then ?

Because I prefer hooks that are easy to reason about to functional abstractions.

> Also, FYI, we did the exact opposite on ruff a few days ago: https://github.com/NixOS/nixpkgs/pull/350654.

I think that should be undone and aligned with the approach in this PR. It doesn't make sense for packages not attached to a Python package set to have Python libraries.
