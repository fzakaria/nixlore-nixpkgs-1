From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: semaphore-compat-1.0.0 [ghc948]
Date: Fri, 22 Nov 2024 16:16:12 +0000
Message-ID: <358179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358179
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. use nixos-24.11 branch or unstable
2. build
```
    pkgs.haskell.packages.ghc948.ghcWithPackages (
      p: [ p.cabal-install ]
    )
```
## Build log

Build Log
```
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Build with /nix/store/840cj8bf01gqkbh6gxrawada0nyla7q3-ghc-9.4.8.
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/g6blf2n2mba51r1blcr1ncnznv5bm7y5-semaphore-compat-1.0.0.tar.gz
source root is semaphore-compat-1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file semaphore-compat-1.0.0/src/System/Semaphore.hs
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Replace Cabal file with edited version from mirror://hackage/semaphore-compat-1.0.0/revision/3.cabal.
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.06eqtdZvTq/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.06eqtdZvTq/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/miz3nzkdwc3hgxc9w3sar3hc03fwkv2p-semaphore-compat-1.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/ik950ihrrf5iqddwlmdgphkdpdhl1ag>
Using Parsec parser
Configuring semaphore-compat-1.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
unix >=2.8.1.0 && <2.9
```
## Additional context

My Haskell knowledge is limited. I need a ghc 9.4.8 with cabal from time to time, to compile and use a coworkers tool.

## Metadata

Not sure how helpful my current system is since I am trying to build a 24.11 one.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241116.e8c38b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source`

 Here's the flake.lock entry which I use while attempting to build.

 ```
    "nixpkgs": {
      "locked": {
        "lastModified": 1731755305,
        "narHash": "sha256-v5P3dk5JdiT+4x69ZaB18B8+Rcu3TIOrcdG4uEX7WZ8=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "057f63b6dc1a2c67301286152eb5af20747a9cb4",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-24.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358179
