From: "fugoes" <fugoes@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: fix linking issues on darwin
Date: Fri, 03 May 2024 01:37:10 +0000
Message-ID: <308669.patch.dd93c34e02f3@nixpkgs.nixlore.dev>
In-Reply-To: <308669@nixpkgs.nixlore.dev>
References: <308669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308669/commits/dd93c34e02f343627789303a12164999a6dff278
X-GitHub-Login: Fugoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/circt/circt-llvm.nix | 9 +++++++--
 pkgs/development/compilers/circt/default.nix    | 9 +++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
index a21b82d93376..6576b4698099 100644
--- a/pkgs/development/compilers/circt/circt-llvm.nix
+++ b/pkgs/development/compilers/circt/circt-llvm.nix
@@ -1,16 +1,19 @@
 { stdenv
+, lib
 , cmake
 , ninja
 , circt
 , llvm
 , python3
+, fixDarwinDylibNames
 }: stdenv.mkDerivation {
   pname = circt.pname + "-llvm";
   inherit (circt) version src;
 
   requiredSystemFeatures = [ "big-parallel" ];
 
-  nativeBuildInputs = [ cmake ninja python3 ];
+  nativeBuildInputs = [ cmake ninja python3 ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   preConfigure = ''
     cd llvm/llvm
@@ -48,7 +51,9 @@
       --replace "\''${_IMPORT_PREFIX}/lib/lib" "$lib/lib/lib" \
       --replace "\''${_IMPORT_PREFIX}/lib/objects-Release" "$lib/lib/objects-Release" \
       --replace "$out/bin/llvm-config" "$dev/bin/llvm-config" # patch path for llvm-config
-  '';
+  '' + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    find "$out/bin/" -type f -exec install_name_tool -add_rpath "$lib/lib" {} \;
+  '');
 
   # circt only use the mlir part of llvm, occasionally there are some unrelated failure from llvm,
   # disable the llvm check, but keep the circt check enabled.
diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index 58174f3fde0a..216541b9815b 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -9,6 +9,7 @@
 , lit
 , gitUpdater
 , callPackage
+, fixDarwinDylibNames
 }:
 
 let
@@ -28,7 +29,9 @@ stdenv.mkDerivation rec {
 
   requiredSystemFeatures = [ "big-parallel" ];
 
-  nativeBuildInputs = [ cmake ninja git pythonEnv ];
+  nativeBuildInputs = [ cmake ninja git pythonEnv ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
   buildInputs = [ circt-llvm ];
 
   cmakeFlags = [
@@ -68,7 +71,9 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     moveToOutput lib "$lib"
-  '';
+  '' + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    find "$out/bin/" -type f -exec install_name_tool -add_rpath "$lib/lib" {} \;
+  '');
 
   passthru = {
     updateScript = gitUpdater {
