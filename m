From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeRustPlatform: hygenic splicing
Date: Sun, 23 Feb 2025 11:25:39 +0000
Message-ID: <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
In-Reply-To: <384493@nixpkgs.nixlore.dev>
References: <384493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384493/commits/c489a3a09a9d368fd600cbbd0f1539f060632c69
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       |  1 -
 pkgs/build-support/rust/hooks/default.nix     |  5 +-
 .../compilers/rust/make-rust-platform.nix     | 64 +++++++++++++------
 3 files changed, 47 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b98fb69b40d9..5fb0810edf71 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -4,7 +4,6 @@
   fetchCargoTarball,
   fetchCargoVendor,
   stdenv,
-  callPackage,
   cargoBuildHook,
   cargoCheckHook,
   cargoInstallHook,
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 76baa7d18168..1f8850ef0fee 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -17,6 +17,7 @@
   # `target/` from which to copy the build artifacts.  It is derived
   # from a stdenv platform (or a JSON file).
   target ? stdenv.targetPlatform.rust.cargoShortTarget,
+  targetStdenv ? pkgsTargetTarget.stdenv,
   tests,
   pkgsCross,
 }:
@@ -105,13 +106,13 @@
         cargoConfig =
           lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
             [target."${stdenv.targetPlatform.rust.rustcTarget}"]
-            "linker" = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc"
+            "linker" = "${targetStdenv.cc}/bin/${targetStdenv.cc.targetPrefix}cc"
           ''
           + ''
             [target."${stdenv.hostPlatform.rust.rustcTarget}"]
             "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
             "rustflags" = [ "-C", "target-feature=${
-              if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"
+              if targetStdenv.targetPlatform.isStatic then "+" else "-"
             }crt-static" ]
           '';
       };
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e7d0da9cbb5b..e9f96a3c98fc 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -1,39 +1,46 @@
 {
   lib,
-  buildPackages,
-  callPackages,
   cargo-auditable,
   config,
-  stdenv,
-  runCommand,
-  generateSplicesForMkScope,
   makeScopeWithSplicing',
+  pkgsBuildBuild,
+  pkgsBuildHost,
+  pkgsBuildTarget,
+  pkgsHostHost,
+  pkgsHostTarget,
+  pkgsTargetTarget,
 }@prev:
 
 {
   rustc,
   cargo,
   cargo-auditable ? prev.cargo-auditable,
-  stdenv ? prev.stdenv,
   ...
 }:
 
-(makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "rustPlatform";
+let
   f =
     self:
     let
       inherit (self) callPackage;
+      callPackages = callPackage ({ callPackages }: callPackages) { };
+      stdenv = callPackage ({ stdenv }: stdenv) { };
+      targetStdenv = callPackage ({ pkgsTargetTarget }: pkgsTargetTarget.stdenv) { };
     in
     {
-      fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
-        git = buildPackages.gitMinimal;
-        inherit cargo;
-      };
+      fetchCargoTarball = callPackage (
+        { buildPackages }:
+        buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
+          inherit stdenv cargo;
+        }
+      ) { };
 
-      fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix {
-        inherit cargo;
-      };
+      fetchCargoVendor = callPackage (
+        { buildPackages }:
+        buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix {
+          inherit cargo;
+        }
+      ) { };
 
       buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
         inherit
@@ -44,16 +51,19 @@
           ;
       };
 
-      importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
-        inherit cargo;
-      };
+      importCargoLock = callPackage (
+        { buildPackages }:
+        buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
+          inherit cargo;
+        }
+      ) { };
 
       rustcSrc = callPackage ./rust-src.nix {
-        inherit runCommand rustc;
+        inherit rustc;
       };
 
       rustLibSrc = callPackage ./rust-lib-src.nix {
-        inherit runCommand rustc;
+        inherit rustc;
       };
 
       # Hooks
@@ -64,6 +74,7 @@
             cargo
             rustc
             callPackage
+            targetStdenv
             ;
         })
         cargoBuildHook
@@ -75,6 +86,19 @@
         bindgenHook
         ;
     };
+in
+(makeScopeWithSplicing' {
+  otherSplices = {
+    selfBuildBuild = lib.makeScope pkgsBuildBuild.newScope f;
+    selfBuildHost = lib.makeScope pkgsBuildHost.newScope f;
+    selfBuildTarget = lib.makeScope pkgsBuildTarget.newScope f;
+    selfHostHost = lib.makeScope pkgsHostHost.newScope f;
+    selfHostTarget = lib.makeScope pkgsHostTarget.newScope f;
+    selfTargetTarget = lib.optionalAttrs (pkgsTargetTarget ? newScope) (
+      lib.makeScope pkgsTargetTarget.newScope f
+    );
+  };
+  inherit f;
 })
 // lib.optionalAttrs config.allowAliases {
   rust = {
