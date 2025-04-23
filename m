From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] spirv-llvm-translator: use attrset for version selection, switch to finalAttrs, add passthru tests for all versions
Date: Wed, 23 Apr 2025 16:23:49 +0000
Message-ID: <401171.patch.adf79f767a76@nixpkgs.nixlore.dev>
In-Reply-To: <401171@nixpkgs.nixlore.dev>
References: <401171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401171/commits/adf79f767a761a594d5cd6bd7a7810b4caf6a663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/spirv-llvm-translator/package.nix      | 78 ++++++++++---------
 1 file changed, 40 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index ba5aa4808a4a..74355a5d1d48 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -9,6 +9,7 @@
   llvm,
   spirv-headers,
   spirv-tools,
+  pkgs,
 }:
 
 let
@@ -16,45 +17,42 @@ let
   isROCm = lib.hasPrefix "rocm" llvm.pname;
 
   # ROCm, if actively updated will always be at the latest version
+  versions = {
+    "19" = {
+      version = "19.1.0";
+      rev = "dad1f0eaab8047a4f73c50ed5f3d1694b78aae97";
+      hash = "sha256-mUvDF5y+cBnqUaHjyiiE8cJGH5MfQMqGFy6bYv9vCVY=";
+    };
+    "18" = rec {
+      version = "18.1.0";
+      rev = "v${version}";
+      hash = "sha256-64guZiuO7VpaX01wNIjV7cnjEAe6ineMdY44S6sA33k=";
+    };
+    "17" = rec {
+      version = "17.0.0";
+      rev = "v${version}";
+      hash = "sha256-Rzm5Py9IPFtS9G7kME+uSwZ/0gPGW6MlL35ZWk4LfHM=";
+    };
+    "16" = rec {
+      version = "16.0.0";
+      rev = "v${version}";
+      hash = "sha256-EUabcYqSjXshbPmcs1DRLvCSL1nd9rEdpqELBrItCW8=";
+    };
+    "15" = rec {
+      version = "15.0.13";
+      rev = "v${version}";
+      hash = "sha256-RnGbBHUUGjIBcakQJO4nAm3/oIrQ8nkx+BC8Evw6Jmc=";
+    };
+    "14" = {
+      version = "14.0.0+unstable-2025-01-28";
+      rev = "9df26b6af308cb834a4013deb8094f386f29accd";
+      hash = "sha256-8VRQwXFbLcYgHtWKs73yuTsy2kkCgYgPqD+W/GPy1BM=";
+    };
+  };
+
   branch =
-    if llvmMajor == "19" then
-      {
-        version = "19.1.0";
-        rev = "dad1f0eaab8047a4f73c50ed5f3d1694b78aae97";
-        hash = "sha256-mUvDF5y+cBnqUaHjyiiE8cJGH5MfQMqGFy6bYv9vCVY=";
-      }
-    else if llvmMajor == "18" then
-      rec {
-        version = "18.1.0";
-        rev = "v${version}";
-        hash = "sha256-64guZiuO7VpaX01wNIjV7cnjEAe6ineMdY44S6sA33k=";
-      }
-    else if llvmMajor == "17" || isROCm then
-      rec {
-        version = "17.0.0";
-        rev = "v${version}";
-        hash = "sha256-Rzm5Py9IPFtS9G7kME+uSwZ/0gPGW6MlL35ZWk4LfHM=";
-      }
-    else if llvmMajor == "16" then
-      rec {
-        version = "16.0.0";
-        rev = "v${version}";
-        hash = "sha256-EUabcYqSjXshbPmcs1DRLvCSL1nd9rEdpqELBrItCW8=";
-      }
-    else if llvmMajor == "15" then
-      rec {
-        version = "15.0.13";
-        rev = "v${version}";
-        hash = "sha256-RnGbBHUUGjIBcakQJO4nAm3/oIrQ8nkx+BC8Evw6Jmc=";
-      }
-    else if llvmMajor == "14" then
-      {
-        version = "14.0.0+unstable-2025-01-28";
-        rev = "9df26b6af308cb834a4013deb8094f386f29accd";
-        hash = "sha256-8VRQwXFbLcYgHtWKs73yuTsy2kkCgYgPqD+W/GPy1BM=";
-      }
-    else
-      throw "Incompatible LLVM version.";
+    versions."${if isROCm then "17" else llvmMajor}"
+      or (throw "Incompatible LLVM version ${llvmMajor}");
 in
 stdenv.mkDerivation {
   pname = "SPIRV-LLVM-Translator";
@@ -141,6 +139,10 @@ stdenv.mkDerivation {
         -change @rpath/libLLVMSPIRVLib.dylib $out/lib/libLLVMSPIRVLib.dylib
     '';
 
+  passthru.tests = lib.genAttrs (lib.attrNames versions) (
+    version: pkgs.spirv-llvm-translator.override { llvm = pkgs."llvm_${version}"; }
+  );
+
   meta = with lib; {
     homepage = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator";
     description = "Tool and a library for bi-directional translation between SPIR-V and LLVM IR";
