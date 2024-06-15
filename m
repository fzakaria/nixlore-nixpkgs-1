From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: hadrian patch fix for fully_static
Date: Sat, 15 Jun 2024 15:35:39 +0000
Message-ID: <317175.c2169924503@nixpkgs.nixlore.dev>
In-Reply-To: <317175@nixpkgs.nixlore.dev>
References: <317175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317175#issuecomment-2169924503
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that e.g. on `nixos-24.05` there's still this code that makes `pkgsStatic` use GHC 9.4 instead of the default 9.6:

```nix
  haskellPackages = dontRecurseIntoAttrs
    # Prefer native-bignum to avoid linking issues with gmp
    # GHC 9.6 rts can't be built statically with hadrian, so we need to use 9.4
    # until 9.8 is ready
    (if stdenv.hostPlatform.isStatic then haskell.packages.native-bignum.ghc94
    # JS backend can't use gmp
    else if stdenv.hostPlatform.isGhcjs then haskell.packages.native-bignum.ghc96
    else haskell.packages.ghc96)
```

https://github.com/NixOS/nixpkgs/blob/3a0e59b841eff01ba5535b1cc807a60eff543c66/pkgs/top-level/all-packages.nix#L15900-L15907

This PR fixes at least part of that; we should see if that can be changed now.

There's still this problem:

* https://github.com/NixOS/nixpkgs/issues/275304
