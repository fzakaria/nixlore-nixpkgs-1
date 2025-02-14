From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.some: build on ghc < 9.8
Date: Fri, 14 Feb 2025 23:06:04 +0000
Message-ID: <382159.rc1956825930@nixpkgs.nixlore.dev>
In-Reply-To: <382159.rc1956823899@nixpkgs.nixlore.dev>
References: <382159@nixpkgs.nixlore.dev> <382159.rc1956823899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382159#discussion_r1956825930
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2740,6 +2740,11 @@ self: super: {
>      })
>    ] super.hailgun;
>  
> +  some =
> +    if lib.versionAtLeast pkgs.haskell.packages.ghc96.ghc.version self.ghc.version

Strictly speaking, this isn't `< 9.8`.
If we had, say, ghc968 but ghc96 resolved to ghc967, this would evaluate as `versionAtLeast 9.6.7 9.6.8` on `ghc968.some`, but I assume that doesn't really happen and saves us some messing with `lib.version.majorMinor`
