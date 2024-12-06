From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.aarch64-multiplatform.glibcLocales` on `aarch64-darwin`
Date: Fri, 06 Dec 2024 01:44:42 +0000
Message-ID: <362272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362272
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `glibcLocales` in `all-packages.nix` should use `targetPlatform`
instead of `hostPlatform` in the conditionals but that gives infinite
recursion in a repl with the options below

also `extraNativeBuildInputs` and `buildPackages` maybe should be `extraBuildInputs` and no `buildPackages.

```
$ nix repl --file . --system aarch64-darwin
nix-repl> pkgsCross.aarch64-multiplatform.haskellPackages.ghc-lib.env
error:
       … while evaluating attribute 'LOCALE_ARCHIVE' of derivation 'ghc-shell-for-ghc-lib-aarch64-unknown-linux-gnu-9.6.6.20240701-aarch64-unknown-linux-gnu'
       error: cannot coerce null to a string: null
       
nix-repl> pkgsCross.aarch64-multiplatform.callPackage pkgs/development/libraries/glibc/locales.nix {}
error: Package ‘glibc-nolibgcc-2.40-36’ in /home/artturin/nixgits/my-nixpkgs/.worktree/2/pkgs/development/libraries/glibc/default.nix:183 is not available on the requested hostPlatform

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362272
