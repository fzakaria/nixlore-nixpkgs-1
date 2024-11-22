From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 12:30:20 +0000
Message-ID: <357113.rc1853842833@nixpkgs.nixlore.dev>
In-Reply-To: <357113.rc1853091532@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.rc1853091532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853842833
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

I'm not a fan of using a functional package abstractions, especially when the amount of code is very similar to not using one and it obscures what's going on.

It took me a couple of minutes to convert the expression originally. Which hooks needed changing was quick & easy to understand.

Transitioning to `buildRustPackage` I have to understand how it's specific mapping of what's called `cargoDeps` in the previous expression & in the hook is called `cargoLock` with no FOD fetcher applied.
These inconsistencies, papercuts & cognitive load makes me just stick to using plain hooks whenever possible.

I've changed this PR anyway because I don't want it to stall, but I think we should _move away_ from `buildRustPackage` & similar.
