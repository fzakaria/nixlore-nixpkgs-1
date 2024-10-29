From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-cbindgen: use merged upstream patch
Date: Tue, 29 Oct 2024 12:44:00 +0000
Message-ID: <352102.patch.4d94972357b2@nixpkgs.nixlore.dev>
In-Reply-To: <352102@nixpkgs.nixlore.dev>
References: <352102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352102/commits/4d94972357b2ba08b846d7f16add23692664a5dc
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... instead of vendoring. This is a follow-up of commit:

  27c05ca83da1ade3ce6acfedc419f61cf3975206
---
 ...t-failures-due-to-CARGO_BUILD_TARGET.patch | 56 -------------------
 .../tools/rust/cbindgen/default.nix           | 12 +++-
 2 files changed, 9 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cbindgen/1010-fix-test-failures-due-to-CARGO_BUILD_TARGET.patch

diff --git a/pkgs/development/tools/rust/cbindgen/1010-fix-test-failures-due-to-CARGO_BUILD_TARGET.patch b/pkgs/development/tools/rust/cbindgen/1010-fix-test-failures-due-to-CARGO_BUILD_TARGET.patch
deleted file mode 100644
index 85baa4fd03e0..000000000000
--- a/pkgs/development/tools/rust/cbindgen/1010-fix-test-failures-due-to-CARGO_BUILD_TARGET.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff --git a/tests/profile.rs b/tests/profile.rs
-index 69433a2..596829d 100644
---- a/tests/profile.rs
-+++ b/tests/profile.rs
-@@ -1,6 +1,7 @@
- use cbindgen::*;
- 
- use serial_test::serial;
-+use std::env;
- use std::path::{Path, PathBuf};
- use std::process::Command;
- 
-@@ -17,7 +18,12 @@ fn build_using_lib(config: fn(Builder) -> Builder) -> tempfile::TempDir {
-         .tempdir()
-         .expect("Creating tmp dir failed");
- 
--    std::env::set_var("CARGO_EXPAND_TARGET_DIR", tmp_dir.path());
-+    unsafe {
-+        env::set_var("CARGO_EXPAND_TARGET_DIR", tmp_dir.path());
-+        env::remove_var("CARGO_BUILD_TARGET");
-+        // ^ avoid unexpected change of layout of the target directory;
-+        // ... see: https://doc.rust-lang.org/cargo/guide/build-cache.html
-+    }
-     let builder = Builder::new()
-         .with_config(Config::from_file(expand_dep_test_dir.join("cbindgen.toml")).unwrap())
-         .with_crate(expand_dep_test_dir);
-@@ -45,6 +51,9 @@ fn build_using_bin(extra_args: &[&str]) -> tempfile::TempDir {
-     Command::new(cbindgen_path)
-         .current_dir(expand_dep_test_dir)
-         .env("CARGO_EXPAND_TARGET_DIR", tmp_dir.path())
-+        .env_remove("CARGO_BUILD_TARGET")
-+        // ^ avoid unexpected change of layout of the target directory;
-+        // ... see: https://doc.rust-lang.org/cargo/guide/build-cache.html
-         .args(extra_args)
-         .output()
-         .expect("build should succeed");
-@@ -87,6 +96,19 @@ fn bin_default_uses_debug_build() {
-     assert_eq!(get_contents_of_dir(target_dir.path()), &["debug"]);
- }
- 
-+#[test]
-+fn bin_ignore_cargo_build_target_in_tests() {
-+    unsafe {
-+        env::set_var("CARGO_BUILD_TARGET", "x86_64-unknown-linux-gnu");
-+    }
-+    assert_eq!(
-+        env::var("CARGO_BUILD_TARGET"),
-+        Ok("x86_64-unknown-linux-gnu".into())
-+    );
-+    // ^ this env var should be ignored:
-+    bin_default_uses_debug_build();
-+}
-+
- #[test]
- fn bin_explicit_debug_build() {
-     let target_dir = build_using_bin(&["--profile", "debug"]);
diff --git a/pkgs/development/tools/rust/cbindgen/default.nix b/pkgs/development/tools/rust/cbindgen/default.nix
index fa3b9fb98b78..8ed1d8261b7e 100644
--- a/pkgs/development/tools/rust/cbindgen/default.nix
+++ b/pkgs/development/tools/rust/cbindgen/default.nix
@@ -10,6 +10,7 @@
 , firefox-unwrapped
 , firefox-esr-unwrapped
 , mesa
+, fetchpatch2
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,9 +25,14 @@ rustPlatform.buildRustPackage rec {
   };
 
   patches = [
-    # open PR: https://github.com/mozilla/cbindgen/pull/1010
-    # see also: https://github.com/NixOS/nixpkgs/pull/298108
-    ./1010-fix-test-failures-due-to-CARGO_BUILD_TARGET.patch
+    (fetchpatch2 {
+      # merged upstream: https://github.com/mozilla/cbindgen/pull/1010
+      name = "1010-fix-test-failures-due-to-CARGO_BUILD_TARGET";
+      url = "https://github.com/mozilla/cbindgen/compare/dce986b8d0a0aac266ebdf2298274844362c56fb...d8432dbc35887952e72eb5d7c62e5dbe3c4b29ff.diff";
+      # ^ using .diff to provide a minimal patch
+      # ... note that `?full_index=1` does not work with commit ranges
+      hash = "sha256-lrMSyRhBK3DZ9PKKW85k7vqlsBUTHn4G1013bVWnbNU=";
+    })
   ];
 
   cargoHash = "sha256-l4FgwXdibek4BAnqjWd1rLxpEwuMNjYgvo6X3SS3fRo=";
