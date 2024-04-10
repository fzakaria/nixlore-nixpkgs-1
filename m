From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.11.20240323 -> 9.11.20240410
Date: Wed, 10 Apr 2024 10:27:38 +0000
Message-ID: <303077.c2047159054@nixpkgs.nixlore.dev>
In-Reply-To: <303077@nixpkgs.nixlore.dev>
References: <303077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303077#issuecomment-2047159054
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann I've run into an issue when building this locally:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/nxc95fg7mgkpsf6lr23gx579z1ih38py-ghc-1b1a92b
source root is ghc-1b1a92b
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

It's related to the `Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch` patch. Do we need to update the patch, or is the patch not necessary anymore with latest HEAD?
