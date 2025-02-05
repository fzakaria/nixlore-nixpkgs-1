From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: use more complete meta.platforms list when doing cross compilation
Date: Wed, 05 Feb 2025 18:55:38 +0000
Message-ID: <379671.rc1943504278@nixpkgs.nixlore.dev>
In-Reply-To: <379671.patch.4c535f670817@nixpkgs.nixlore.dev>
References: <379671@nixpkgs.nixlore.dev> <379671.patch.4c535f670817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379671#discussion_r1943504278
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -417,7 +417,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ];
> -    platforms = rustc.tier1TargetPlatforms;
> +    # if we do cross compilation, we can target platforms with no host compiler support, too
> +    platforms =
> +      if (stdenv.buildPlatform != stdenv.hostPlatform) then
> +        rustc.targetPlatforms
> +      else
> +        rustc.tier1TargetPlatforms;

No, this would be incorrect.  This describes which platforms we can build the compiler for.  If you made this change, it would express that rustc can be built for any platform that rustc can target, which is not true.

One change that would be correct, though, would be that we could use a broader list for fastCross — in that case , the "rustc" package is actually only libstd, so we could list every platform libstd supports in the platform list.
