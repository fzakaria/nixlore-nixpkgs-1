From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.base_4_20_0_1 & haskellPackages.base_4_21_0_0 `ghc-internal-9.1201.0 is marked as broken`
Date: Tue, 21 Jan 2025 13:56:58 +0000
Message-ID: <375512.c2604807859@nixpkgs.nixlore.dev>
In-Reply-To: <375512@nixpkgs.nixlore.dev>
References: <375512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375512#issuecomment-2604807859
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When deleting the broken markation of ghc-internal I get the following response:
```
error: builder for '/nix/store/yzciqmpxm9w4lgnb7qvb7c262ag6lwla-ghc-internal-9.1201.0.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/cx1pk3j091vfwkn36y8wbwdvizvma6ms-ghc-9.6.6.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7a6k9vs641042b7s4id7y4hgbqfc5ani-ghc-internal-9.1201.0.tar.gz
       > source root is ghc-internal-9.1201.0
       > setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "ghc-internal-9.1201.0/src/GHC/Internal/Word.hs"
       > Running phase: patchPhase
       > Running phase: compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/tmp.0Zc9NalCzD/setup-package.conf.d -threaded
       > [1 of 2] Compiling Main             ( Setup.hs, /build/tmp.0Zc9NalCzD/Main.o )
       > [2 of 2] Linking Setup
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > configureFlags: --verbose --prefix=/nix/store/1w0iw3nc8kvjlaigqa6jvbxv0l9ydc9f-ghc-internal-9.1201.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/bbbvkb3wkxvjmcbvjvb920vkksnci0v5-ghc-internal-9.1201.0-doc/share/doc/ghc-internal-9.1201.0 --with-gcc=gcc --package-db=/build/tmp.0Zc9NalCzD/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/zk8k3jn46g6zxysccq3pbj8n9mr1ggi8-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/af26rdavng72z6qi08p52jhg5qynlg7n-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/anj79qqjcz0g69qp032jkmq2ka30x88b-elfutils-0.192/lib --extra-lib-dirs=/nix/store/4yv04mylgabfi1vdnl0cr83q5qax4ch7-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring ghc-internal-9.1201.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > ghc-prim >=0.11 && <0.14
       >
       For full logs, run 'nix log /nix/store/yzciqmpxm9w4lgnb7qvb7c262ag6lwla-ghc-internal-9.1201.0.drv'.
```
It seems the library dependency ghc-prim is not pointing to the right package `haskellPackages.ghc-prim_0_11_0`
