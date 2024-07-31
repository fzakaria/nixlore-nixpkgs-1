From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package for fresh hledger doesn't run because paired with old dependencies
Date: Wed, 31 Jul 2024 15:15:29 +0000
Message-ID: <331322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331322
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the `hledger_1_34` package fails, apparently because it uses `hledger-libs` as input instead of `hledger-libs_1_34` as would be required to run:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/haskell-modules/hackage-packages.nix#L152186
```console
$ nix-shell -p haskellPackages.hledger_1_34
this derivation will be built:
  /nix/store/wqj1w9vy1ym3yvj1ayq95cha36yq1133-hledger-1.34.drv
building '/nix/store/wqj1w9vy1ym3yvj1ayq95cha36yq1133-hledger-1.34.drv'...
[...]
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.h67XflJMoQ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.h67XflJMoQ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
configureFlags: --verbose --prefix=/nix/store/377a1rp8wijzzxdx2whrzljbb3x775dz-hledger-1.34 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/di8whlj358xmxnw9pajqqd868gmx5w65-hledger-1.34-doc/share/doc/hledger-1.34 --with-gcc=gcc --package-db=/build/tmp.h67XflJMoQ/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/a1370wggay4293caa9z82dc5dazmyg5a-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/q085zx93v7krdw8c92mbwvfhwypck9g9-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191/lib --extra-lib-dirs=/nix/store/ip431mx66mcnbbzfphfzvr1h61vddc2q-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring hledger-1.34...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
hledger-lib >=1.34 && <1.35

error: builder for '/nix/store/wqj1w9vy1ym3yvj1ayq95cha36yq1133-hledger-1.34.drv' failed with exit code 1;
       last 25 log lines:
       > calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/98y4hp5b6xg20v3w2zni33plrn598h31-mmorph-1.2.0
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/vfzrsghv5w2vyccikx6xg2fh90z9aq2q-ghc-9.6.5.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zbsacgj0rzzs61vi9013j89g6sh7lz3y-hledger-1.34.tar.gz
       > calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/zbsacgj0rzzs61vi9013j89g6sh7lz3y-hledger-1.34.tar.gz
       > source root is hledger-1.34
       > calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
       > setting SOURCE_DATE_EPOCH to timestamp 1717289156 of file hledger-1.34/hledger.cabal
       > Running phase: patchPhase
       > Running phase: compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/tmp.h67XflJMoQ/setup-package.conf.d -threaded
       > [1 of 2] Compiling Main             ( Setup.hs, /build/tmp.h67XflJMoQ/Main.o )
       > [2 of 2] Linking Setup
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > calling 'preConfigure' function hook '_multioutConfig'
       > configureFlags: --verbose --prefix=/nix/store/377a1rp8wijzzxdx2whrzljbb3x775dz-hledger-1.34 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/di8whlj358xmxnw9pajqqd868gmx5w65-hledger-1.34-doc/share/doc/hledger-1.34 --with-gcc=gcc --package-db=/build/tmp.h67XflJMoQ/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/a1370wggay4293caa9z82dc5dazmyg5a-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/q085zx93v7krdw8c92mbwvfhwypck9g9-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191/lib --extra-lib-dirs=/nix/store/ip431mx66mcnbbzfphfzvr1h61vddc2q-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring hledger-1.34...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > hledger-lib >=1.34 && <1.35
       >
       For full logs, run 'nix-store -l /nix/store/wqj1w9vy1ym3yvj1ayq95cha36yq1133-hledger-1.34.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331322
