From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.some: build on ghc < 9.8
Date: Tue, 25 Feb 2025 12:51:22 +0000
Message-ID: <382159.rc1969721275@nixpkgs.nixlore.dev>
In-Reply-To: <382159.rc1956823899@nixpkgs.nixlore.dev>
References: <382159@nixpkgs.nixlore.dev> <382159.rc1956823899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382159#discussion_r1969721275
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

Personally I'd prefer messing with `lib.version.majorMinor` and putting that behind a little util we can use for this sort of thing. 
But I wouldn't want to have two conventions going on, so I'd only do that if we were adopting that going forward.
Long-term, do you think we want to move away from per-ghc override file to per-override ghc checks?  (similarly to my cabal2nix conditionals work, which would automatically handle this particular conditional dep)
