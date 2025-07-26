From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Sat, 26 Jul 2025 20:54:45 +0000
Message-ID: <424162.c3123374637@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3123374637
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wondering, though, why _does_ it it depend on GHC 9.12?

If I try building with any later version, the build fails.  I think it's to do with Cabal versions.  This is the output of `nix-build -A oama` if I bump the GHC version used to `ghc92`, on the `haskell-packages` branch.
```console
building '/nix/store/f8prms55xb75wvw67nm7x65lbgahlypv-oama-0.20.2.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/h9hjxz6fw5wxksamwn1d4mfac7q3yxx2-ghc-9.2.8.
Running phase: unpackPhase
unpacking source archive /nix/store/2rsiarvjbavbp536wsnr7xl09rrm92v0-oama-bbe5a6d
source root is oama-bbe5a6d
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.EWNh3Q0DnA/setup-package.conf.d -threaded
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.EWNh3Q0DnA/Main.o )
Linking Setup ...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/9ghjcn9h7ligl175zmgdbi7w90zprhdi-oama-0.20.2 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.EWNh3Q0DnA/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib --extra-lib-dirs=/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/b3fnpzhiqz05x68kmar2av1n5ma5s316-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pi0qlx5s0ij1v76jl4dlzjccxcxzw56i-numactl-2.0.18/lib
Using Parsec parser
Warning: oama.cabal:0:0: Unsupported cabal-version 3.12. See
https://github.com/haskell/cabal/issues/4899.

Setup: Failed parsing "./oama.cabal".
```
