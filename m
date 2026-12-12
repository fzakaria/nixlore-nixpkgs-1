From: "elopez" <elopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: TH sometimes SIGILLs on aarch64-linux
Date: Sat, 12 Dec 2026 05:13:23 +0000
Message-ID: <601170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601170
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212051323.f70wR9QGoi-fshB1PJVID9SsJKrG43xkRDeZjmg5Ifc@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Template Haskell sometimes SIGILLs on aarch64 linux. I have used Codex with GPT-6 to debug this issue and it pointed me at this report and fix upstream that was recently merged as the cause and its solution:

https://gitlab.haskell.org/ghc/ghc/-/merge_requests/16686
https://gitlab.haskell.org/ghc/ghc/-/work_items/27807

I've also used Codex to prepare the small reproducers below.

### Steps to reproduce

1. Prepare the files below on a directory
2. `nix-build --no-out-link th.nix --arg nixpkgs '(builtins.getFlake "github:NixOS/nixpkgs/aa994752b26810444f71141fd14eb427c0748824").outPath'`
3. Observe failure (log below)

Probe.hs:
```haskell
{-# LANGUAGE ForeignFunctionInterface #-}
module Probe (probe) where

import Foreign.C.Types (CLong(..))

foreign import ccall unsafe "probe" probe :: IO CLong
```
Check.hs
```haskell
{-# LANGUAGE TemplateHaskell #-}
module Check where

import Language.Haskell.TH.Syntax (runIO)
import Probe (probe)

$(do value <- runIO probe
     if value == 2 then pure [] else fail ("T27807 returned " ++ show value))
```
th.nix:
```nix
{ nixpkgs }:

let
  pkgs = import nixpkgs { system = "aarch64-linux"; };
  assembly = pkgs.fetchurl {
    url = "https://gitlab.haskell.org/ghc/ghc/-/raw/c64fc3194b622d98d02052c2e1abb26b80ae0671/testsuite/tests/rts/linker/T27807.s";
    hash = "sha256-Ojc38yy1w+NQbaVJqPHJGOB865sDRdtiJ1ysRKyaOzE=";
  };
in
pkgs.runCommand "ghc-27807-th-repro" {
  nativeBuildInputs = [ pkgs.haskell.compiler.ghc912 pkgs.binutils ];
} ''
  cp ${./Check.hs} Check.hs
  cp ${./Probe.hs} Probe.hs
  cp ${assembly} T27807.s
  ghc -v0 -c T27807.s
  ar rcs libprobe.a T27807.o
  ghc -v0 --make -fforce-recomp -fobject-code \
    -fexternal-interpreter -no-link Check.hs -L. -lprobe
  printf 'Template Haskell splice returned 2\n' | tee "$out"
''
```
### Minimal reproducer
```sh
nix-build --no-out-link th.nix --arg nixpkgs '(builtins.getFlake "github:NixOS/nixpkgs/aa994752b26810444f71141fd14eb427c0748824").outPath'
```
### Expected behaviour

The compilation does not SIGILL and die.

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv
building '/nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv' on 'ssh-ng://builder@linux-builder'...
copying 2 paths...
copying path '/nix/store/9j57y7a2qpc8mb78plj8wihqmfaladfv-Check.hs' to 'ssh-ng://builder@linux-builder'...
copying path '/nix/store/bpm38akzf1k741f1ssnl8w4a9jc759c1-Probe.hs' to 'ssh-ng://builder@linux-builder'...
building '/nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv'...
Check.hs:1:1: error: [GHC-87897]
    Exception when trying to run compile-time code:
      External interpreter terminated (-4)
    Code: (do value <- runIO probe
              if value == 2 then
                  pure []
              else
                  fail ("T27807 returned " ++ show value))
  |
1 | {-# LANGUAGE TemplateHaskell #-}
  | ^

error: build of '/nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv' on 'ssh-ng://builder@linux-builder' failed: Cannot build '/nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ip5j83sq5qwbdpy1y3ipfs1ffnbgx6g7-ghc-27807-th-repro
       Last 12 log lines:
       > Check.hs:1:1: error: [GHC-87897]
       >     Exception when trying to run compile-time code:
       >       External interpreter terminated (-4)
       >     Code: (do value <- runIO probe
       >               if value == 2 then
       >                   pure []
       >               else
       >                   fail ("T27807 returned " ++ show value))
       >   |
       > 1 | {-# LANGUAGE TemplateHaskell #-}
       >   | ^
       >
       For full logs, run:
         nix-store -l /nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv
error: Cannot build '/nix/store/pmiv7nfwp29slrlhvqsji2rk59yfw04f-ghc-27807-th-repro.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ip5j83sq5qwbdpy1y3ipfs1ffnbgx6g7-ghc-27807-th-repro
```
### Additional context

I was able to prepare the above reproducer based on the upstream test, and doing a crude backport of the change onto iserv-proxy seems to fix my real use case (building the Echidna fuzzer). I'm in the process of rebuilding GHC with the patch to see if it also all works fine there. Would it be possible to cherry pick this fix for (at least) GHC 9.12 in nixpkgs? I believe the patch should apply to 9.12 and 9.14.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/6zfk42jfb7zvz00x80gr63jk3r5lap3h-source`

### Notify maintainers

@guibou @cdepillabout @maralorn @sternenseemann @wolfgangwalther

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601170
