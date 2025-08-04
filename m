From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:05:56 +0000
Message-ID: <383165.rc2251939150@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.c85e1af63107@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.c85e1af63107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251939150
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -232,7 +230,8 @@ let
>    #
>    # Same as our GHC, unless we're cross, in which case it is native GHC with the
>    # same version, or ghcjs, in which case its the ghc used to build ghcjs.
> -  nativeGhc = buildHaskellPackages.ghc;
> +  setupGhc =

I'm against the `setupGhc` change. We shouldn't do strange hacks that deviates from the standard Nixpkgs way of doing things unnecessarily. `Setup.hs` should be compiled using the build->build compiler, but we're using the build->host one here.

We are violating the user's configuration here, i.e. `build` ought to be dynamic!
