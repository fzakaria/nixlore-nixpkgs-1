From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix clang-19 by using system libgit2 / lib
Date: Mon, 11 Nov 2024 21:26:42 +0000
Message-ID: <355124.rc1837225820@nixpkgs.nixlore.dev>
In-Reply-To: <355124.patch.bc96a0bc4f33@nixpkgs.nixlore.dev>
References: <355124@nixpkgs.nixlore.dev> <355124.patch.bc96a0bc4f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355124#discussion_r1837225820
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
> @@ -25,22 +22,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    depsBuildBuild = [ pkg-config ];
>  
>    nativeBuildInputs = [
>      cargo-c
> -    libgit2
>      nasm
> +    zlib

this seems wrong. I think it has something to do with `pkg-config` in `depsBuildBuild`. moving `pegs-config` to `nativeBuildInputs` makes things work as I'd expect -- `zlib` only required in `buildInputs`
