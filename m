From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 07:57:04 +0000
Message-ID: <357113.rc1853430686@nixpkgs.nixlore.dev>
In-Reply-To: <357113.rc1853091532@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.rc1853091532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853430686
X-GitHub-Login: GaetanLepage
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

> Because I prefer hooks that are easy to reason about to functional abstractions.

I am not sure to understand your point...
I think that rust packages should be using `buildRustPackage` if possible. For specific and complex cases, we sometimes need to use `mkDerivation`, but here it doesn't look like it's required.
