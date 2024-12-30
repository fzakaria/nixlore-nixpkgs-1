From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] format pkgs/build-support/rust/hooks/default.nix
Date: Mon, 30 Dec 2024 15:24:00 +0000
Message-ID: <369424.patch.4e54dd0c519c@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424/commits/4e54dd0c519c6f5d0101de9e01f719e3ac16820a
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix | 84 ++++++++++++++---------
 1 file changed, 52 insertions(+), 32 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 37d1b6686255..35d2e9844dae 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -1,59 +1,72 @@
-{ buildPackages
-, callPackage
-, cargo
-, cargo-nextest
-, clang
-, lib
-, makeSetupHook
-, maturin
-, rust
-, rustc
-, stdenv
+{
+  buildPackages,
+  callPackage,
+  cargo,
+  cargo-nextest,
+  clang,
+  lib,
+  makeSetupHook,
+  maturin,
+  rust,
+  rustc,
+  stdenv,
 
-# This confusingly-named parameter indicates the *subdirectory of
-# `target/` from which to copy the build artifacts.  It is derived
-# from a stdenv platform (or a JSON file).
-, target ? stdenv.hostPlatform.rust.cargoShortTarget
+  # This confusingly-named parameter indicates the *subdirectory of
+  # `target/` from which to copy the build artifacts.  It is derived
+  # from a stdenv platform (or a JSON file).
+  target ? stdenv.hostPlatform.rust.cargoShortTarget,
 }:
 
 {
-  cargoBuildHook = callPackage ({ }:
+  cargoBuildHook = callPackage (
+    { }:
     makeSetupHook {
       name = "cargo-build-hook.sh";
       propagatedBuildInputs = [ cargo ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec setEnv;
       };
-    } ./cargo-build-hook.sh) {};
+    } ./cargo-build-hook.sh
+  ) { };
 
-  cargoCheckHook = callPackage ({ }:
+  cargoCheckHook = callPackage (
+    { }:
     makeSetupHook {
       name = "cargo-check-hook.sh";
       propagatedBuildInputs = [ cargo ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec setEnv;
       };
-    } ./cargo-check-hook.sh) {};
+    } ./cargo-check-hook.sh
+  ) { };
 
-  cargoInstallHook = callPackage ({ }:
+  cargoInstallHook = callPackage (
+    { }:
     makeSetupHook {
       name = "cargo-install-hook.sh";
       propagatedBuildInputs = [ ];
       substitutions = {
         targetSubdirectory = target;
       };
-    } ./cargo-install-hook.sh) {};
+    } ./cargo-install-hook.sh
+  ) { };
 
-  cargoNextestHook = callPackage ({ }:
+  cargoNextestHook = callPackage (
+    { }:
     makeSetupHook {
       name = "cargo-nextest-hook.sh";
-      propagatedBuildInputs = [ cargo cargo-nextest ];
+      propagatedBuildInputs = [
+        cargo
+        cargo-nextest
+      ];
       substitutions = {
         inherit (rust.envVars) rustHostPlatformSpec;
       };
-    } ./cargo-nextest-hook.sh) {};
+    } ./cargo-nextest-hook.sh
+  ) { };
 
-  cargoSetupHook = callPackage ({ }:
+  cargoSetupHook = callPackage (
+    { }:
     makeSetupHook {
       name = "cargo-setup-hook.sh";
       propagatedBuildInputs = [ ];
@@ -71,12 +84,16 @@
             [target."${stdenv.hostPlatform.rust.rustcTarget}"]
             "linker" = "${rust.envVars.ccForHost}"
           ''}
-          "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
+          "rustflags" = [ "-C", "target-feature=${
+            if stdenv.hostPlatform.isStatic then "+" else "-"
+          }crt-static" ]
         '';
       };
-    } ./cargo-setup-hook.sh) {};
+    } ./cargo-setup-hook.sh
+  ) { };
 
-  maturinBuildHook = callPackage ({ pkgsHostTarget }:
+  maturinBuildHook = callPackage (
+    { pkgsHostTarget }:
     makeSetupHook {
       name = "maturin-build-hook.sh";
       propagatedBuildInputs = [
@@ -87,14 +104,17 @@
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
       };
-    } ./maturin-build-hook.sh) {};
+    } ./maturin-build-hook.sh
+  ) { };
 
-    bindgenHook = callPackage ({}: makeSetupHook {
+  bindgenHook = callPackage (
+    { }:
+    makeSetupHook {
       name = "rust-bindgen-hook";
       substitutions = {
         libclang = (lib.getLib clang.cc);
         inherit clang;
       };
-    }
-    ./rust-bindgen-hook.sh) {};
+    } ./rust-bindgen-hook.sh
+  ) { };
 }
