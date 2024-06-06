From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghc910
Date: Thu, 06 Jun 2024 19:21:12 +0000
Message-ID: <317813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317813
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build "nixpkgs/release-24.05#haskell.compiler.ghc910"`

### Build log
nix log /nix/store/rm2gv2sr5sliyr5b9iw8233jp3w3d6xx-ghc-9.10.1-source.drv

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/zbk236pd71id8hjkzscz386hjv5z0sp3-ghc-9.10.1-src.tar.xz
source root is ghc-9.10.1
setting SOURCE_DATE_EPOCH to timestamp 1715318299 of file ghc-9.10.1/utils/hpc/src/Trace/Hpc/Parser.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/32kfndxy8dbaa47jbpg2fp4lsd4wcxmg-docs-sphinx-7-ghc98.patch
patching file docs/users_guide/rtd-theme/layout.html
applying patch /nix/store/cz1vxgj0sjw51g8vx7bh4r6vl3j9xxgj-Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
patching file libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs
Hunk #1 FAILED at 46.
Hunk #2 FAILED at 56.
2 out of 2 hunks FAILED -- saving rejects to file libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule.hs.rej
patching file libraries/Cabal/Cabal/src/Distribution/Simple/Build/PathsModule/Z.hs
Hunk #1 succeeded at 19 (offset 1 line).
Hunk #2 succeeded at 62 (offset 9 lines).
Hunk #3 succeeded at 155 (offset 9 lines).
Hunk #4 succeeded at 191 (offset 9 lines).
Hunk #5 succeeded at 201 (offset 9 lines).
Hunk #6 succeeded at 245 (offset 9 lines).
patching file libraries/Cabal/cabal-dev-scripts/src/GenPathsModule.hs
patching file libraries/Cabal/templates/Paths_pkg.template.hs
Hunk #1 succeeded at 14 (offset 5 lines).
Hunk #2 succeeded at 77 (offset 5 lines).
Hunk #3 succeeded at 111 (offset 5 lines).
```

### Additional context

I'm trying to build GHC 9.10 on my M1 and its failing to apply a patch.

This occurs in nixpkgs/master (10b7b6a) as well as the 24.05 release. (shown above)

### Notify maintainers

@sternenseemann @maralorn 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/justin.bailey/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317813
