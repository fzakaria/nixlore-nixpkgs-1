From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Sat, 26 Jul 2025 21:42:52 +0000
Message-ID: <424162.c3123419178@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3123419178
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GHC 9.2 is _much_ older than GHC 9.12, you may want to try GHC 9.8 which is the current default version, for example.

Oh, how embarrassing.  My brain was in decimal mode, not versioning mode. :facepalm:  Once again, with `ghc98`.
```console
building '/nix/store/9gv1qjfawgygwsqmw9pnml3gk9v4m1y8-oama-0.20.2.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/gvjpcpd0kfa5b7wsc2ad6rsk75kk1g38-ghc-9.8.4.
Running phase: unpackPhase
unpacking source archive /nix/store/2rsiarvjbavbp536wsnr7xl09rrm92v0-oama-bbe5a6d
source root is oama-bbe5a6d
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.Zu4NU6dTGz/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.Zu4NU6dTGz/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/m31b1x27i007qb0gyw1fl951y1vlp1w8-oama-0.20.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.Zu4NU6dTGz/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib --extra-lib-dirs=/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/n5fkds5i1pzcbv85x4v89hdlbx2l9kwz-elfutils-0.193/lib --extra-lib-dirs=/nix/store/b3fnpzhiqz05x68kmar2av1n5ma5s316-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pi0qlx5s0ij1v76jl4dlzjccxcxzw56i-numactl-2.0.18/lib
Using Parsec parser
Warning: oama.cabal:0:0: Unsupported cabal-version 3.12. See
https://github.com/haskell/cabal/issues/4899.
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-73f4:Distribution.Simple.Utils
Error: Setup: Failed parsing "./oama.cabal".
```
