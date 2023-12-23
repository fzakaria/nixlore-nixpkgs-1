From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] haskellPackages.{repa,hip}: Apply build fixes
Date: Sat, 23 Dec 2023 11:11:01 +0000
Message-ID: <276275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276275
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is for merging into #279413, cc @sternenseemann.

## Description of changes

One does not simply `import Graphics.Image.Processing`.

This fixes the build of the `hip` package under ghc94, ghc96, ghc98. Because `repa` is a dependency, that also gets a patch so that it builds.

## Things done

```
nix build --system x86_64-linux .#haskell.packages.ghc9{4,6,8}.{hip,repa-{io,algorithms}}
```

I haven't opened upstream issues/PRs yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276275
base-commit: b467011351530967a84bbcee53da3c0e755be83a
