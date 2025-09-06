From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Sat, 06 Sep 2025 13:00:07 +0000
Message-ID: <381265.rc2327321986@nixpkgs.nixlore.dev>
In-Reply-To: <381265.patch.f8560ade011b@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev> <381265.patch.f8560ade011b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2327321986
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -424,12 +410,6 @@ in
> [...]
>        };
>        ghc810 = packages.ghc8107;
> -      ghc902 = callPackage ../development/haskell-modules {
> -        buildHaskellPackages = bh.packages.ghc902;
> -        ghc = bh.compiler.ghc902;
> -        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.0.x.nix { };
> -      };
> -      ghc90 = packages.ghc902;

Let's add a throwing alias for `ghc90`, similar to the one we added for `ghcjs` and `ghcjs810`. I would not add one for `ghc902`, since we have never added aliases to minor version removals, so far.
