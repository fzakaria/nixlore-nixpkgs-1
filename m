From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust-cbindgen: use merged upstream patch
Date: Tue, 29 Oct 2024 12:43:59 +0000
Message-ID: <352102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352102
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... instead of vendoring.

**Note:** targeted `staging-next` but only tested on top of `master`.

This is a follow-up of commit: 27c05ca83da1ade3ce6acfedc419f61cf3975206, in which we vendored the patch since upstream was unresponsive at that time. Now that the patch has been merged in:
- https://github.com/mozilla/cbindgen/pull/1010

... it would be better for us to vendor the patch (which is improved with upstream feedback).

I am targeting `staging-next` but if it's not appropriate, just let me know and I can re-target! P.S. The fetched patch in plain text here (`nix build --file . rust-cbindgen.patches; cat result`):
```patch
diff --git a/tests/profile.rs b/tests/profile.rs
index 69433a2b..0e7eba7d 100644
--- a/tests/profile.rs
+++ b/tests/profile.rs
@@ -1,6 +1,7 @@
 use cbindgen::*;
 
 use serial_test::serial;
+use std::env;
 use std::path::{Path, PathBuf};
 use std::process::Command;
 
@@ -17,7 +18,12 @@
         .tempdir()
         .expect("Creating tmp dir failed");
 
-    std::env::set_var("CARGO_EXPAND_TARGET_DIR", tmp_dir.path());
+    unsafe {
+        env::set_var("CARGO_EXPAND_TARGET_DIR", tmp_dir.path());
+        env::remove_var("CARGO_BUILD_TARGET");
+        // ^ avoid unexpected change of layout of the target directory;
+        // ... see: https://doc.rust-lang.org/cargo/guide/build-cache.html
+    }
     let builder = Builder::new()
         .with_config(Config::from_file(expand_dep_test_dir.join("cbindgen.toml")).unwrap())
         .with_crate(expand_dep_test_dir);
@@ -45,6 +51,9 @@
     Command::new(cbindgen_path)
         .current_dir(expand_dep_test_dir)
         .env("CARGO_EXPAND_TARGET_DIR", tmp_dir.path())
+        .env_remove("CARGO_BUILD_TARGET")
+        // ^ avoid unexpected change of layout of the target directory;
+        // ... see: https://doc.rust-lang.org/cargo/guide/build-cache.html
         .args(extra_args)
         .output()
         .expect("build should succeed");
@@ -87,6 +96,16 @@
     assert_eq!(get_contents_of_dir(target_dir.path()), &["debug"]);
 }
 
+#[test]
+#[serial]
+fn bin_ignore_cargo_build_target_in_tests() {
+    unsafe {
+        env::set_var("CARGO_BUILD_TARGET", "x86_64-unknown-linux-gnu");
+    }
+    // ^ this env var should be ignored:
+    bin_default_uses_debug_build();
+}
+
 #[test]
 fn bin_explicit_debug_build() {
     let target_dir = build_using_bin(&["--profile", "debug"]);
```
Build log on top of master: https://github.com/bryango/nix-build-action/actions/runs/11574144911/job/32217761733

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352102
base-commit: 66b454af8644280582f6395f8da29dc0658cee96
