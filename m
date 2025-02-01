From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-internal: cannot find dependency ghc-prim
Date: Sat, 01 Feb 2025 12:16:47 +0000
Message-ID: <378533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378533
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

haskellPackages.ghc-internal is marked as broken. When allowing broken packages the build fails unreasonably on x86-64-linux and aarch64-darwin with a dependency ghc-prim not available even though it is.

### Steps to reproduce

inside the nixpkgs repo
``` sh
export NIXPKGS_ALLOW_BROKEN=1
nix build --impure .#haskellPackages.ghc-internal
```
### Expected behaviour

the dependency ghc-prim should be usable so that ghc-internal hopefully no longer needs to be marked as broken

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/fmk3w7fm5dflnznb2i66s3bh0yx0kk2v-ghc-internal-9.1201.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/lfvs58pk967wbxn5lvv9qfvf1vbdhn24-ghc-9.6.6.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7a6k9vs641042b7s4id7y4hgbqfc5ani-ghc-internal-9.1201.0.tar.gz
       > source root is ghc-internal-9.1201.0
       > setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "ghc-internal-9.1201.0/src/GHC/Internal/Word.hs"
       > Running phase: patchPhase
       > Running phase: compileBuildDriverPhase
       > setupCompileFlags: -package-db=/private/tmp/nix-build-ghc-internal-9.1201.0.drv-0/tmp.Y1J8kW0z27/setup-package.conf.d -threaded
       > [1 of 2] Compiling Main             ( Setup.hs, /private/tmp/nix-build-ghc-internal-9.1201.0.drv-0/tmp.Y1J8kW0z27/Main.o )
       > Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > [2 of 2] Linking Setup
       > Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > configureFlags: --verbose --prefix=/nix/store/6q9xzs9h13arqnlb821l9dqvr625q3a8-ghc-internal-9.1201.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/g5r13kpwlk1nfhplgl9pyp2hncsajj61-ghc-internal-9.1201.0-doc/share/doc/ghc-internal-9.1201.0 --with-gcc=clang --package-db=/private/tmp/nix-build-ghc-internal-9.1201.0.drv-0/tmp.Y1J8kW0z27/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dj29c2yynbanh00jh0xw2yzym0501g2l-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/w57x52wz4b1x1ldh3i372smrrr7p0biw-libffi-35/lib --extra-lib-dirs=/nix/store/n8bkkqxn9n3rzpsq3vj57qaskxv1sw2b-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xlrxyhdh3irs3fh5rc94y99n9mvpjj7v-libiconv-107/lib --extra-include-dirs=/nix/store/cvl21fnjrwqcw59vkvhfdfl5w4d0xfaw-libcxx-19.1.6-dev/include --extra-lib-dirs=/nix/store/v2qjr45k2qqmjn0sjd5ilc0y9hl06rd6-libcxx-19.1.6/lib --extra-include-dirs=/nix/store/v4mfn5ac8pqpkz8ig51qmz737n5cpp1k-compiler-rt-libc-19.1.6-dev/include --extra-lib-dirs=/nix/store/6hbwahhjph68bm3nnb5r7g0hzag1n53j-compiler-rt-libc-19.1.6/lib --extra-include-dirs=/nix/store/60v52ynj47kjc87xy2xh46rpaawljqpm-libiconv-107-dev/include --extra-lib-dirs=/nix/store/xlrxyhdh3irs3fh5rc94y99n9mvpjj7v-libiconv-107/lib --extra-include-dirs=/nix/store/pa34wly9knz47f3ix7c8wncsf9n43x2l-libresolv-83-dev/include --extra-lib-dirs=/nix/store/yi23jg9jzalw2285w9m7wi3mq2cd4b8h-libresolv-83/lib --extra-include-dirs=/nix/store/2fn1rdhw568mvyny08bnf8jv3spm4397-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1aqp5cad014y7m5l29q2h1aj60zxi87n-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s0afcdp0lx1isbmvlh8yc0w36x3a5lhq-libutil-72/lib --extra-include-dirs=/nix/store/0q8qdim08a65xpd9v7b7dr5zv1y79lhg-cups-headers-2.4.11/include
       > Using Parsec parser
       > Configuring ghc-internal-9.1201.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > ghc-prim >=0.11 && <0.14
       >
       For full logs, run 'nix log /nix/store/fmk3w7fm5dflnznb2i66s3bh0yx0kk2v-ghc-internal-9.1201.0.drv'.
```
### Additional context

ghc-prim is available with version 0.13.0 even though the logs call it missing

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/67jxrm0qawiwvhvhakqrfzq65hpjjm8w-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378533
