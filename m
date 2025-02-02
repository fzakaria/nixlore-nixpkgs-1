From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Sun, 02 Feb 2025 08:03:22 +0000
Message-ID: <377954.c2629288995@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#issuecomment-2629288995
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did notice the same warning can show up multiple times when building a dependent with multiple paths to it.

Actually, not sure this is true. 
I tried turning the warnings always on to see how cluttered things got and huh, what's going on here? Eval happens 3x on pkgsCross.ghcjs ?
```
$ nix-build -A haskell.packages.ghc912.reflex-dom --dry-run
evaluation warning: override for haskell.packages.ghc912.constraints-extras may no longer be needed
evaluation warning: override for haskell.packages.ghc912.haskell-src-meta may no longer be needed
evaluation warning: override for haskell.packages.ghc912.newtype-generics may no longer be needed
evaluation warning: override for haskell.packages.ghc912.dependent-sum-template may no longer be needed
these 82 derivations will be built:
...

$ nix-build -A pkgsCross.ghcjs.haskell.packages.ghc912.reflex-dom --dry-run
evaluation warning: reflex-dom builds with JS backend but it is missing fixes for working at runtime
evaluation warning: override for haskell.packages.ghc912.constraints-extras may no longer be needed
evaluation warning: override for haskell.packages.ghc912.constraints-extras may no longer be needed
evaluation warning: override for haskell.packages.ghc912.constraints-extras may no longer be needed
evaluation warning: override for haskell.packages.ghc912.haskell-src-meta may no longer be needed
evaluation warning: override for haskell.packages.ghc912.haskell-src-meta may no longer be needed
evaluation warning: override for haskell.packages.ghc912.haskell-src-meta may no longer be needed
evaluation warning: override for haskell.packages.ghc912.newtype-generics may no longer be needed
evaluation warning: override for haskell.packages.ghc912.newtype-generics may no longer be needed
evaluation warning: override for haskell.packages.ghc912.newtype-generics may no longer be needed
evaluation warning: override for haskell.packages.ghc912.dependent-sum-template may no longer be needed
evaluation warning: override for haskell.packages.ghc912.dependent-sum-template may no longer be needed
evaluation warning: override for haskell.packages.ghc912.dependent-sum-template may no longer be needed
these 118 derivations will be built:
...
```
