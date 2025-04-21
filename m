From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Mon, 21 Apr 2025 21:02:58 +0000
Message-ID: <371032.c2819500050@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2819500050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the current report in https://github.com/cdepillabout/nix-haskell-updates-status:
- All musl-related failures are temporary build failures of one of the dependencies, they actually build fine.
- `haskell.packages.ghc948.haskell-language-server` is a flaky build as well, builds fine for me.
- The failures for postgrest / pkgsStatic will be resolved after merging into `staging`, the fix is already on there.
- For `haskell.packages.ghc9122.cabal2nix`, see #400177 - not a blocker for this cycle.
- For `haskell.packages.{ghc981,ghc982,ghc983}.{ghc-lib-parser,hlint,haskell-language-server}`, see #400626.
- `haskellPackages.large-records` and thus `haskellPackages.proto3-suite` have been failing for some months and a fix is not in sight, AFAICT.
- We need to bring in https://github.com/NixOS/cabal2nix/pull/654.

Discussion about how to solve the current merge conflict is in #400565.

Imho we should do the following and then merge:
- #400626
- #400565
- https://github.com/NixOS/cabal2nix/pull/654

Anything, that I am missing?
