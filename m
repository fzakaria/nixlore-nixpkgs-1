From: "mantvis" <mantvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: texmath
Date: Wed, 22 Jan 2025 17:28:54 +0000
Message-ID: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884
X-GitHub-Login: mantvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

When building `quatro`on unstable build fails because of dependency `texmath` which fails because of something to do with typst version.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/44rc59xp6nwp5jcgpl50b6jm3dlz6dfa-texmath-0.12.8.12.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/cx1pk3j091vfwkn36y8wbwdvizvma6ms-ghc-9.6.6.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/b07kcdfivi11b6a65jdl5pr0rcy4m1jn-texmath-0.12.8.12.tar.gz
       > source root is texmath-0.12.8.12
       > setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "texmath-0.12.8.12/texmath.cabal"
       > Running phase: patchPhase
       > Running phase: compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/tmp.HK9VlGqpmj/setup-package.conf.d -threaded
       > [1 of 2] Compiling Main             ( Setup.lhs, /build/tmp.HK9VlGqpmj/Main.o )
       > [2 of 2] Linking Setup
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > configureFlags: --verbose --prefix=/nix/store/jdwj3rwa9627qd7r131q1hn2y6ssgwwg-texmath-0.12.8.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/c2a06nqgdgh6970iba5m38c0lp9ph5fj-texmath-0.12.8.12-doc/share/doc/texmath-0.12.8.12 --with-gcc=gcc --package-db=/build/tmp.HK9VlGqpmj/package.conf.d --ghc-option=-j14 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/zk8k3jn46g6zxysccq3pbj8n9mr1ggi8-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/af26rdavng72z6qi08p52jhg5qynlg7n-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/anj79qqjcz0g69qp032jkmq2ka30x88b-elfutils-0.192/lib --extra-lib-dirs=/nix/store/4yv04mylgabfi1vdnl0cr83q5qax4ch7-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring texmath-0.12.8.12...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > typst-symbols >=0.1.7 && <0.1.8
       >
       For full logs, run 'nix log /nix/store/44rc59xp6nwp5jcgpl50b6jm3dlz6dfa-texmath-0.12.8.12.drv'.
error: 1 dependencies of derivation '/nix/store/4nxba04j37s3rjsxwj0ay3kh3xwivvnr-pandoc-3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sb9wxqf46zp16p1nv9vm153i3wp327n5-pandoc-cli-3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5a8v37wvfmjhpahwm7szwqzgqavng8w-quarto-1.6.39.drv' failed to build
```
### Additional context

On hydra, I found that `quatro` fails to build because of `texmath`, but I couldn't find the right version of `texmath` (0.12.8.12) that fails to build :/

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05beta742084.9e4d5190a948`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

Currently there are no maintainers of `haskellPackages.texmath` or `haskellPackages.texmath_0_12_8_11`

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375884
