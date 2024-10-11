From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.postgrest on `aarch64-darwin`
Date: Fri, 11 Oct 2024 09:37:06 +0000
Message-ID: <347885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347885
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *haskellPackages.postgrest*

### Build log
```
src/PostgREST/Version.hs:12:1: error: [-Wdeprecations, Werror=deprecations]
    Module ‘Paths_postgrest’:
      "The following functions have been omitted by a nixpkgs-specific patch to Cabal: getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir"
   |
12 | import Paths_postgrest    (version)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/PostgREST/Version.hs:22:23: error: [GHC-63394] [-Wdeprecations, Werror=deprecations]
    In the use of ‘version’ (imported from Paths_postgrest):
    "The following functions have been omitted by a nixpkgs-specific patch to Cabal: getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir"
   |
22 |   toUtf8 (showVersion version) <> preRelease <> gitRev
   |                       ^^^^^^^

src/PostgREST/Version.hs:38:83: error: [GHC-63394] [-Wdeprecations, Werror=deprecations]
    In the use of ‘version’ (imported from Paths_postgrest):
    "The following functions have been omitted by a nixpkgs-specific patch to Cabal: getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir"
   |
38 |   | otherwise    =  "v" <> (T.intercalate "." . map show . take 2 $ versionBranch version)
   |                                                                                   ^^^^^^^

src/PostgREST/Version.hs:44:25: error: [GHC-63394] [-Wdeprecations, Werror=deprecations]
    In the use of ‘version’ (imported from Paths_postgrest):
    "The following functions have been omitted by a nixpkgs-specific patch to Cabal: getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir"
   |
44 |   length (versionBranch version) == 4
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/556di2dgvcsxf0n14hcf616r5ydvv2rj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347885
