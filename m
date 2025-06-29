From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc902Binary: init at 9.0.2
Date: Sun, 29 Jun 2025 13:59:06 +0000
Message-ID: <411397.c3016724418@nixpkgs.nixlore.dev>
In-Reply-To: <411397@nixpkgs.nixlore.dev>
References: <411397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411397#issuecomment-3016724418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this (on current haskell-updates), GHC 9.4 is still broken on darwin:

```
[ 48 of 269] Compiling Distribution.Compat.Environment ( libraries/Cabal/Cabal/src/Distribution/Compat/Environment.hs, bootstrapping/Distribution/Compat/Enviro>

In file included from /private/tmp/nix-build-ghc-9.4.8.drv-0/ghc57315_0/ghc_399.c:4:0: error:


In file included from /nix/store/fl1in32z09qnd7n8bja3pyv8i2i58igm-ghc-binary-9.0.2/lib/ghc-9.0.2/lib/../lib/aarch64-osx-ghc-9.0.2/rts-1.0.2/include/ffi.h:66:0:>


/nix/store/fl1in32z09qnd7n8bja3pyv8i2i58igm-ghc-binary-9.0.2/lib/ghc-9.0.2/lib/../lib/aarch64-osx-ghc-9.0.2/rts-1.0.2/include/ffitarget.h:6:10: error:
     fatal error: 'ffitarget_arm64.h' file not found
        6 | #include "ffitarget_arm64.h"
          |          ^~~~~~~~~~~~~~~~~~~
  |
6 | #include "ffitarget_arm64.h"
  |          ^
1 error generated.
`clang' failed in phase `C Compiler'. (Exit code: 1)
ghc/ghc.mk:110: ghc/stage1/package-data.mk: No such file or directory
make[1]: *** [utils/ghc-cabal/ghc.mk:50: utils/ghc-cabal/dist/build/tmp/ghc-cabal] Error 1
make: *** [Makefile:124: all] Error 2
```

The check-list says you tested darwin, @sternenseemann. Did this regress since merging this PR? Or did you only test GHC 9.0.2 binary?
