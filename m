From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: allow passing in cargoDeps
Date: Mon, 09 Sep 2024 15:17:03 +0000
Message-ID: <340798.patch.7243e1b6657f@nixpkgs.nixlore.dev>
In-Reply-To: <340798@nixpkgs.nixlore.dev>
References: <340798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340798/commits/7243e1b6657f0713809facaa5c3246fe2d336a63
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful when constructing overlays and trying to copy a
buildRustPackage from a different package
---
 .../rust/build-rust-package/default.nix              | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 40b7a6181232..937c45322b95 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -36,6 +36,7 @@
 , cargoDepsHook ? ""
 , buildType ? "release"
 , meta ? {}
+, cargoDeps ? null
 , cargoLock ? null
 , cargoVendorDir ? null
 , checkType ? buildType
@@ -59,14 +60,15 @@
 , buildAndTestSubdir ? null
 , ... } @ args:
 
-assert cargoVendorDir == null && cargoLock == null
+assert cargoVendorDir == null && cargoLock == null && cargoDeps == null
     -> !(args ? cargoSha256 && args.cargoSha256 != null) && !(args ? cargoHash && args.cargoHash != null)
     -> throw "cargoHash, cargoVendorDir, or cargoLock must be set";
 
 let
 
-  cargoDeps =
-    if cargoVendorDir != null then null
+  cargoDeps' =
+    if cargoDeps != null then cargoDeps
+    else if cargoVendorDir != null then null
     else if cargoLock != null then importCargoLock cargoLock
     else fetchCargoTarball ({
       inherit src srcs sourceRoot preUnpack unpackPhase postUnpack cargoUpdateHook;
@@ -98,7 +100,9 @@ assert useSysroot -> !(args.doCheck or true);
 stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
   RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
 } // {
-  inherit buildAndTestSubdir cargoDeps;
+  inherit buildAndTestSubdir;
+
+  cargoDeps = cargoDeps';
 
   cargoBuildType = buildType;
 
