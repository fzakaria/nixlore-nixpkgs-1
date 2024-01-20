From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Haskell `ghcide-test-utils` (marked broken)
Date: Sat, 20 Jan 2024 09:09:56 +0000
Message-ID: <282273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282273
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Package marked broken on both `master` and `haskell-updates`.

```
nix build nixpkgs#haskellPackages.ghcide-test-utils
```

or

```
nix build nixpkgs/haskell-updates#haskellPackages.ghcide-test-utils
```


I think this needs to be fixed in a new Hackage release.

### Build log

Here is the build failure on `haskell-updates`, if `markBroken` is removed:
(should be solved here https://github.com/NixOS/nixpkgs/issues/282411)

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

https://search.nixos.org/packages?channel=unstable&show=haskellPackages.ghcide-test-utils&from=0&size=50&sort=relevance&type=packages&query=ghcide-test


https://hackage.haskell.org/package/ghcide-test-utils

https://github.com/haskell/haskell-language-server/tree/master/ghcide#readme

### Notify maintainers
There are no maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info
copying path '/nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-17-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`



```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282273
