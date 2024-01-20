From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Haskell `ghcide` on `haskell-updates` branch
Date: Sat, 20 Jan 2024 21:11:50 +0000
Message-ID: <282411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282411
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
nix build nixpkgs/haskell-updates#haskellPackages.ghcide
```

### Build log

```

session-loader/Development/IDE/Session/Implicit.hs:45:43: error: [GHC-76037]
    Not in scope: type constructor or class ‘CradleTree’
    Suggested fix:
      Perhaps use one of these:
        ‘CradleType’ (imported from HIE.Bios.Config),
        data constructor ‘CradleNone’ (imported from HIE.Bios.Types)
   |
45 | inferCradleTree :: FilePath -> MaybeT IO (CradleTree a, FilePath)
   |                                           ^^^^^^^^^^

session-loader/Development/IDE/Session/Implicit.hs:74:39: error: [GHC-76037]
    Not in scope: type constructor or class ‘CradleTree’
    Suggested fix:
      Perhaps use one of these:
        ‘CradleType’ (imported from HIE.Bios.Config),
        data constructor ‘CradleNone’ (imported from HIE.Bios.Types)
   |
74 | stackCradle :: FilePath -> MaybeT IO (CradleTree a, FilePath)
   |                                       ^^^^^^^^^^

session-loader/Development/IDE/Session/Implicit.hs:96:35: error: [GHC-76037]
    Not in scope: type constructor or class ‘CradleTree’
    Suggested fix:
      Perhaps use one of these:
        ‘CradleType’ (imported from HIE.Bios.Config),
        data constructor ‘CradleNone’ (imported from HIE.Bios.Types)
   |
96 | simpleCabalCradle :: FilePath -> (CradleTree a, FilePath)
   |                                   ^^^^^^^^^^

```

### Additional context

The package is not marked `broken`.

I have opened an issue with `haskell-language-server` https://github.com/haskell/haskell-language-server/issues/3994


This will also help solve a different build failure: https://github.com/NixOS/nixpkgs/issues/282273

### Notify maintainers

https://search.nixos.org/packages?channel=unstable&show=haskellPackages.ghcide&from=0&size=50&sort=relevance&type=packages&query=ghcide
There is no maintainer

### Metadata



---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282411
