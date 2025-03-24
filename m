From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-source-version: update cargo hash if exists
Date: Mon, 24 Mar 2025 19:12:16 +0000
Message-ID: <392827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392827
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let `gitUpdater` work with `rustPlatform.buildRustPackage`; if `$attr.cargoHash` exists, update it.

### Current behavior

If we do something like
```nix
rustPlatform.buildRustPackage {
  ...

  passthru.updateScript = gitUpdater {
    rev-prefix = "v";
  };

  ...
}
```
we would get error like

https://github.com/NixOS/nixpkgs/blob/97dc21f791250738292997703f42e8ff49363367/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L68-L76

because `cargoHash` was never updated.

### Why now?

Since https://github.com/NixOS/nixpkgs/pull/349360 is here, rust packages no longer bundle their `flake.lock` inside nixpkgs and now their `cargoDeps` only depend on `cargoHash`, making updates much easier to automate.

### Difference from original hash replacing logic

I copied most of the hash updating behavior from the original script, but 1) default to replacing a fake sha256 hash as I see no one using sha512 in `cargoHash`; and 2) skipped non-SRI-style hash handling since `cargoSha256` is deprecated:

https://github.com/NixOS/nixpkgs/blob/fb65bbfb1d7cb509a998239f8bd31fc07fae9a3e/doc/languages-frameworks/rust.section.md?plain=1#L52-L59

### Testing

I only tested this against `firecracker` so far. Appreciate if other maintainers can test on their rust packages also. 🙏
```diff
diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 293c9057a..8adab8d0b 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
   cmake,
   gcc,
   rust-bindgen,
@@ -75,6 +76,11 @@ rustPlatform.buildRustPackage rec {
     runHook postInstall
   '';

+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    ignoredVersions = "dev";
+  };
+
   meta = with lib; {
     description = "Secure, fast, minimal micro-container virtualization";
     homepage = "http://firecracker-microvm.io";
```
Open to suggestions, whether this is something needed or not; or if this should be implemented somewhere else and not polluting the `update-source-version`.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392827
base-commit: 3ddf642adf0583864d969db49e45744ac84430e1
