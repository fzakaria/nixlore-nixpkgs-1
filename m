From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.hledger-lib_1_41
Date: Thu, 30 Jan 2025 15:45:11 +0000
Message-ID: <377564.c2624858801@nixpkgs.nixlore.dev>
In-Reply-To: <377564@nixpkgs.nixlore.dev>
References: <377564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377564#issuecomment-2624858801
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hledger_1_41` itself fails because it can't find the lib
```
warning: Git tree '/Users/fbs/dotfiles' is dirty
error: builder for '/nix/store/478iyfcwmyxnzp4lwsrs7rl61cjr4jca-hledger-1.41.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > configureFlags: --verbose --prefix=/nix/store/gzpwmyx0nm6p9w79pa2pnid581rkz4jw-hledger-1.41 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/x0yhhnj3z7adsrnxnmqvwca0ch8y0qxg-hledger-1.41-doc/share/doc/hledger-1.41 --with-gcc=clang --package-db=/private/tmp/nix-build-hledger-1.41.drv-0/tmp.839WTARoX0/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dj29c2yynbanh00jh0xw2yzym0501g2l-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/w57x52wz4b1x1ldh3i372smrrr7p0biw-libffi-35/lib --extra-lib-dirs=/nix/store/n8bkkqxn9n3rzpsq3vj57qaskxv1sw2b-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xlrxyhdh3irs3fh5rc94y99n9mvpjj7v-libiconv-107/lib --extra-include-dirs=/nix/store/cvl21fnjrwqcw59vkvhfdfl5w4d0xfaw-libcxx-19.1.6-dev/include --extra-lib-dirs=/nix/store/v2qjr45k2qqmjn0sjd5ilc0y9hl06rd6-libcxx-19.1.6/lib --extra-include-dirs=/nix/store/v4mfn5ac8pqpkz8ig51qmz737n5cpp1k-compiler-rt-libc-19.1.6-dev/include --extra-lib-dirs=/nix/store/6hbwahhjph68bm3nnb5r7g0hzag1n53j-compiler-rt-libc-19.1.6/lib --extra-include-dirs=/nix/store/60v52ynj47kjc87xy2xh46rpaawljqpm-libiconv-107-dev/include --extra-lib-dirs=/nix/store/xlrxyhdh3irs3fh5rc94y99n9mvpjj7v-libiconv-107/lib --extra-include-dirs=/nix/store/pa34wly9knz47f3ix7c8wncsf9n43x2l-libresolv-83-dev/include --extra-lib-dirs=/nix/store/yi23jg9jzalw2285w9m7wi3mq2cd4b8h-libresolv-83/lib --extra-include-dirs=/nix/store/2fn1rdhw568mvyny08bnf8jv3spm4397-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1aqp5cad014y7m5l29q2h1aj60zxi87n-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s0afcdp0lx1isbmvlh8yc0w36x3a5lhq-libutil-72/lib --extra-include-dirs=/nix/store/0q8qdim08a65xpd9v7b7dr5zv1y79lhg-cups-headers-2.4.11/include
       > Using Parsec parser
       > Configuring hledger-1.41...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > hledger-lib >=1.41 && <1.42
       >
       For full logs, run 'nix log /nix/store/478iyfcwmyxnzp4lwsrs7rl61cjr4jca-hledger-1.41.drv'.
error: 1 dependencies of derivation '/nix/store/zxi8l1cyzkrav7cbfg3n0fncfkvhdfdn-hledger-1.41-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fj6af7l159fiv1ppp8vgdhxxpw77ra6m-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j50g7dsvb6yamnmxrnzh5l1ildlmjdg9-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1gr1wcwffiiradga4agks9h4yz08wrv3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0ify693pzhhnylzhxgrhid0lsil5igx8-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4aivd78qll4qcmqwrfjvbg7rbq1v0gc-home-manager-generation.drv' failed to build
```
