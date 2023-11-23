From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segfault in Cabal on x86_64-darwin
Date: Thu, 23 Nov 2023 18:55:13 +0000
Message-ID: <269478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269478
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Haskell `Cabal-3.8.1.0` crashes on x86_64-darwin, with a segmentation fault.

### Steps To Reproduce

1. Have an `x86_64-darwin` builder (local or remote)
1. `nix build github:hercules-ci/hercules-ci-agent/faf9f95adb1b490f0d684ec6b89fb2524f7576a6#packages.x86_64-darwin.internal-hercules-ci-cnix-store`

### Expected behavior

`Setup`, aka `Cabal` does not crash during the build.


### Logs

```
Preprocessing library for hercules-ci-cnix-store-0.3.4.0..
Building library for hercules-ci-cnix-store-0.3.4.0..
[ 1 of 14] Compiling Hercules.CNix.Encapsulation ( src/Hercules/CNix/Encapsulation.hs, dist/build/Hercules/CNix/Encapsulation.o, dist/build/Hercules/CNix/Encapsulation.dyn_o )
[ 2 of 14] Compiling Hercules.CNix.Std.Set ( src/Hercules/CNix/Std/Set.hs, dist/build/Hercules/CNix/Std/Set.o, dist/build/Hercules/CNix/Std/Set.dyn_o )
/nix/store/7rcd7azlydj7f0nrp4khnbgx8bzb14b7-stdenv-darwin/setup: line 1569: 44283 Segmentation fault: 11  ./Setup build
builder for '/nix/store/ck23axivcfmlb07az8plps3b7nny04ap-hercules-ci-cnix-store-0.3.4.0.drv' failed with exit code 139;
```

No warnings precede it. [full log](https://hercules-ci.com/accounts/github/hercules-ci/derivations/%2Fnix%2Fstore%2Fck23axivcfmlb07az8plps3b7nny04ap-hercules-ci-cnix-store-0.3.4.0.drv/log?via-job=8039377b-2aec-4a97-97e0-17435f354839)

### Additional context

`Setup.hs` uses `cabal-pkg-config-version-hook`, but that package only contains safe code (`Cabal`, `process`, `lens`, no FFI).
This suggests a bug in Cabal or the GHC that built it.

The store has no corruptions.

### Notify maintainers

@NixOS/haskell 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
```

Channel info removed - not in use.

Built by `nix-daemon` on a nix-darwin system using nixpkgs bf744fe904


### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269478
