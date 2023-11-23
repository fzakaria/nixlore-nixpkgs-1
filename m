From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphene-hardened-malloc: migrate to by-name, build light variant
Date: Thu, 23 Nov 2023 18:10:12 +0000
Message-ID: <266540.rc1403648607@nixpkgs.nixlore.dev>
In-Reply-To: <266540.rc1403153642@nixpkgs.nixlore.dev>
References: <266540@nixpkgs.nixlore.dev> <266540.rc1403153642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266540#discussion_r1403648607
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
> @@ -23,9 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    for VARIANT in default light; do make $makeFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES} VARIANT=$VARIANT; done
> +
> +    runHook postBuild
> +  '';

From my tinkering, looks like both `makeTargets` and `makeFlags` won't work with how hardened_malloc's Makefile handles VARIANT.

From what I experimented with, we have 2 variants left:
- `let mkMalloc = variant: stdenv.mkDerivation {}; in { graphene-hardened-malloc = mkMalloc "default"; graphene-hardened-malloc-light = mkMalloc "light"; }`
  but this will create `graphene-hardened-malloc.default` and `graphene-hardened-malloc.light` + I don't like how these `let blabla = stdenv.mkDerivation in` look 🙄 
- we can introduce an overridable variant attribute like [mimalloc package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/mimalloc/default.nix#L2) and then override it in the module.
