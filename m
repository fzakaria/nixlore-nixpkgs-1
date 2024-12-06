From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] buildRustPackage: add useFetchCargoVendor flag
Date: Fri, 06 Dec 2024 02:25:25 +0000
Message-ID: <362288.patch.ed988d4763e4@nixpkgs.nixlore.dev>
In-Reply-To: <362288@nixpkgs.nixlore.dev>
References: <362288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362288/commits/ed988d4763e445da88035af763e0e4ac1a0da2f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37ce479c7b1c38f1fb46473709e1817ea56c756d)
---
 pkgs/build-support/rust/build-rust-package/default.nix | 8 ++++++++
 pkgs/development/compilers/rust/make-rust-platform.nix | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 6ce4cadfd1cf..6e8d13415dea 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -1,6 +1,7 @@
 { lib
 , importCargoLock
 , fetchCargoTarball
+, fetchCargoVendor
 , stdenv
 , callPackage
 , cargoBuildHook
@@ -36,6 +37,7 @@
 , cargoDepsHook ? ""
 , buildType ? "release"
 , meta ? {}
+, useFetchCargoVendor ? false
 , cargoLock ? null
 , cargoVendorDir ? null
 , checkType ? buildType
@@ -67,6 +69,12 @@ let
   cargoDeps =
     if cargoVendorDir != null then null
     else if cargoLock != null then importCargoLock cargoLock
+    else if useFetchCargoVendor then (fetchCargoVendor {
+      inherit src srcs sourceRoot preUnpack unpackPhase postUnpack;
+      name = cargoDepsName;
+      patches = cargoPatches;
+      hash = args.cargoHash;
+    } // depsExtraArgs)
     else fetchCargoTarball ({
       inherit src srcs sourceRoot preUnpack unpackPhase postUnpack cargoUpdateHook;
       name = cargoDepsName;
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 81c1ac960f9a..4078041928be 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -22,7 +22,7 @@ rec {
 
   buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
     inherit stdenv cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
-      fetchCargoTarball importCargoLock rustc cargo cargo-auditable;
+      fetchCargoTarball fetchCargoVendor importCargoLock rustc cargo cargo-auditable;
   };
 
   importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix { inherit cargo; };
