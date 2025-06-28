From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch: fix and enable strictDeps build
Date: Sat, 28 Jun 2025 21:35:39 +0000
Message-ID: <412487.rc2173532634@nixpkgs.nixlore.dev>
In-Reply-To: <412487.rc2118166154@nixpkgs.nixlore.dev>
References: <412487@nixpkgs.nixlore.dev> <412487.rc2118166154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412487#discussion_r2173532634
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-KmuJruzQRFunhwUGz3bHhXgtD2m4+5Vk0n7xhzVBMWs=";
>    };
>  
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    SDL2

Why would that be the case? With `SDL2` in `nativeBuildInputs` it's added to path and `sdl2-config` is available.

I've verified that `github:ethancedwards8/nixpkgs/anarch-strictdeps#pkgsCross.aarch64-multiplatform.anarch` builds successfully on `x86-64_linux`.
