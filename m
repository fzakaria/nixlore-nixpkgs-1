From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmobar: mutually recursive outputs with znver3 cpu microarch enabled and llvm backend
Date: Thu, 05 Jun 2025 22:47:11 +0000
Message-ID: <414362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414362
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11) (hash: c2a03962b8e24e669fb37b7df10e7c79531ff1a4)
- Master (hash: 9c75d5175cfc752ca296bf45232992f251498649)
- Stable (hash: c2a03962b8e24e669fb37b7df10e7c79531ff1a4)

### Describe the bug

NOTE: I've tried unstable, master, and 25.05 stable.

With znver3 enabled for haskell packages, xmobar does not seem to build, with error:
```
error: cycle detected in build of '/nix/store/qj8qdkl9ib1z96ni8v9rsf3ws0gqi8fn-xmobar-0.49.drv' in the references of output 'bin' from output 'out'
┏━ 1 Errors:
┃ error: cycle detected in build of '/nix/store/qj8qdkl9ib1z96ni8v9rsf3ws0gqi8fn-xmobar-0.49.drv' in the references of output 'bin' from output 'out'
```

Note that there's a high chance that I may be doing something else wrong when doing the override. What leads me to think this might be a bug with xmobar is that all the other packages I'm using seem to build fine and come with tje extra vector instructions enabled (I checked with elfx86exts).

It's also worth noting that `wherefrom-compat`'s checkPhase is broken. I'm not really sure what's going wrong there either. The error without its checkPhase disabled is:

```
error: builder for '/nix/store/7rl8ky8hjbwys28d3jw9f289m19h7sqm-wherefrom-compat-0.1.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/strip
       > Using tar found on system at:
       > /nix/store/wrxvqj822kz8746608lgns7h8mkpn79f-gnutar-1.35/bin/tar
       > No uhc found
       > Running phase: buildPhase
       > Preprocessing library for wherefrom-compat-0.1.1.1..
       > Building library for wherefrom-compat-0.1.1.1..
       > [1 of 1] Compiling GHC.InfoProv.Compat ( src/GHC/InfoProv/Compat.hs, dist/build/GHC/InfoProv/Compat.o, dist/build/GHC/InfoProv/Compat.dyn_o )
       > [1 of 1] Compiling GHC.InfoProv.Compat ( src/GHC/InfoProv/Compat.hs, dist/build/GHC/InfoProv/Compat.p_o )
       > Preprocessing test suite 'test' for wherefrom-compat-0.1.1.1..
       > Building test suite 'test' for wherefrom-compat-0.1.1.1..
       > [1 of 1] Compiling Main             ( test/Spec.hs, dist/build/test/test-tmp/Main.o )
       > [2 of 2] Linking dist/build/test/test
       > Running phase: checkPhase
       > Running 1 test suites...
       > Test suite test: RUNNING...
       > Tests
       >   whereFrom works: FAIL
       >     test/Spec.hs:14:
       >     whereFrom shouldn't be Nothing
       >
       > 1 out of 1 tests failed (0.00s)
       > Test suite test: FAIL
       > Test suite logged to: dist/test/wherefrom-compat-0.1.1.1-test.log
       > 0 of 1 test suites (0 of 1 test cases) passed.
       For full logs, run:
         nix log /nix/store/7rl8ky8hjbwys28d3jw9f289m19h7sqm-wherefrom-compat-0.1.1.1.drv
error: 1 dependencies of derivation '/nix/store/7k62xmgz6qghhk562rbmgjph2jbbpkjv-nothunks-0.3.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s7hl93c3b1mr0m74z8sp6r77s7dpn4hw-unordered-containers-0.2.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4r6gka72kawr54wp5h8c07p4favlpyiv-aeson-2.2.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jrvcbwhwj9qmz2r4ygy7qwmqxqzqn478-lens-5.3.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2n4dfdk6pqsc95wysx7mjzz8hbcmqhn4-mono-traversable-1.0.21.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/60n6a8hdxka043si60gq741ach1q586b-quickcheck-instances-0.3.32.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1gqfkazmjgiyjh9pz564r0a1xx862yb7-serialise-0.2.6.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fxgvrnq8vzvmi847b0rmxkghj1yvhzlk-xmobar-0.49.drv' failed to build
```

### Steps to reproduce


```bash
nix build --expr 'let nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/9c75d5175cfc752ca296bf45232992f251498649"; in
let
  pkgs = import nixpkgs {
    localSystem = "x86_64-linux";
    hostPlatform = {
      system = "x86_64-linux";
      gcc.arch = "znver3";
      gcc.tune = "znver3";
      gcc.abi = "64";
    };
    targetPlatform = {
      system = "x86_64-linux";
      gcc.arch = "znver3";
      gcc.tune = "znver3";
      gcc.abi = "64";
    };
    config = {
      cudaSupport = true;
      allowUnfree = true;
      allowUnsupportedSystem = true;
    };
    overlays = [
      (
        final: prev:
        let
          inherit (final) lib;
          makeGhcOptions = opts: lib.concatStringsSep " " (map (opt: "--ghc-option=${opt}") opts);
        in

        {
          haskell = prev.haskell // {
            packages = prev.haskell.packages // {
              ghc984 = prev.haskell.packages.ghc984.override {
                overrides = hfinal: hprev: {
                  mkDerivation =
                    args:
                    hprev.mkDerivation (
                      args
                      // {
                        configureFlags = (args.configureFlags or [ ]) ++ [
                          (makeGhcOptions [
                            "-fllvm"
                            "-optc=-march=znver3"
                            "-optlo=-mcpu=znver3"
                            # "-optlo=-flto"
                            "-O2"
                          ])
                        ];
                      }
                    );
                };
              };
            };
          };
        }
      )
      (final: prev: {
        haskellPackages = prev.haskellPackages.extend (
          hself: hsuper: {
            wherefrom-compat = hsuper.wherefrom-compat.overrideAttrs (oldAttrs: {
              doCheck = false;
            });
          }
        );
      })
      (final: prev: {
        haskell = prev.haskell // {
          compiler = prev.haskell.compiler // {
            ghc984 = prev.haskell.compiler.ghc984.override {
              useLLVM = true;
            };
          };
        };
      })

    ];
  };
in
pkgs.xmobar
'
```

### Expected behaviour

xmobar would build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250530.e32e3fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/6hlw2rswydjvcbgzr22v9n75fdp96hdl-source`
```

### Notify maintainers

Given how incredibly niche this issue is (I can't find anyone else who has tried to do this on sourcegraph's search...), I'm sort of reluctant to ping anyone. I just wanted to document the issue in case someone has interest (and more knowledge of the haskell ecosystem) to help debug it.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414362
