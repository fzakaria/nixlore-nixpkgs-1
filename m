From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphene-hardened-malloc: migrate to by-name, build light variant
Date: Sat, 11 Nov 2023 16:09:26 +0000
Message-ID: <266540.rc1390247746@nixpkgs.nixlore.dev>
In-Reply-To: <266540.patch.b1e8c3bdeaa2@nixpkgs.nixlore.dev>
References: <266540@nixpkgs.nixlore.dev> <266540.patch.b1e8c3bdeaa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266540#discussion_r1390247746
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
> @@ -23,9 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
>    # these tests cover use as a build-time-linked library
>    checkTarget = "test";
>  
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    for VARIANT in default light; do make VARIANT=$VARIANT; done

```suggestion
    for VARIANT in default light; do make $makeFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES} VARIANT=$VARIANT; done
```
