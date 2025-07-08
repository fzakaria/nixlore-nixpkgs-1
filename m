From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.postgrest (darwin)
Date: Tue, 08 Jul 2025 14:35:47 +0000
Message-ID: <422911.c3049220310@nixpkgs.nixlore.dev>
In-Reply-To: <422911@nixpkgs.nixlore.dev>
References: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911#issuecomment-3049220310
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `cabal2nix` the same way. Fails with either that segmentation fault or:

```
[ 1 of 19] Compiling Distribution.Nixpkgs.Color ( src/Distribution/Nixpkgs/Color.hs, dist/build/Distribution/Nixpkgs/Color.p_o )
ghc-9.6.7: internal error: Relocation target for PAGE21 out of range.
    (GHC version 9.6.7 for aarch64_apple_darwin)
    Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
/nix/store/8rxrkp0f1d8563nkmdz6dswffsbk1f8m-stdenv-darwin/setup: line 1771: 45939 Abort trap: 6           ./Setup build
```

This leads me to https://gitlab.haskell.org/ghc/ghc/-/issues/25572, which leads me to a fixed issue https://gitlab.haskell.org/ghc/ghc/-/issues/24648.. and then further down the chain to some fixes that seem to have been made with GHC 9.10.

And indeed, `pkgsStatic.haskell.packages.native-bignum.ghc910.cabal2nix` builds on aarch64-darwin!

Thus, I will try to build PostgREST with GHC 9.10 and see whether that fixes it, too.
