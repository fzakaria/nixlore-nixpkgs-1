From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: move pname
Date: Mon, 31 Mar 2025 02:58:39 +0000
Message-ID: <394778.patch.d8c0eeb5e868@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/d8c0eeb5e8680daf0d2d13f1cf053a300d6a92a6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libunwind/default.nix     | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index d687d63c010f..5676af817ec2 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -16,10 +16,9 @@
   getVersionFile,
 }:
 let
-  pname = "libunwind";
   src' =
     if monorepoSrc != null then
-      runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (
+      runCommand "libunwind-src-${version}" { inherit (monorepoSrc) passthru; } (
         ''
           mkdir -p "$out"
         ''
@@ -27,7 +26,7 @@ let
           cp -r ${monorepoSrc}/cmake "$out"
         ''
         + ''
-          cp -r ${monorepoSrc}/${pname} "$out"
+          cp -r ${monorepoSrc}/libunwind "$out"
           mkdir -p "$out/libcxx"
           cp -r ${monorepoSrc}/libcxx/cmake "$out/libcxx"
           cp -r ${monorepoSrc}/libcxx/utils "$out/libcxx"
@@ -52,7 +51,7 @@ let
     lib.optionalString
       (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18"))
       ''
-        cd ../${pname}
+        cd ../libunwind
         chmod -R u+w .
       '';
 
@@ -76,7 +75,9 @@ in
 stdenv.mkDerivation (
   finalAttrs:
   {
-    inherit pname version patches;
+    pname = "libunwind";
+
+    inherit version patches;
 
     src = src';
 
@@ -84,7 +85,7 @@ stdenv.mkDerivation (
       if lib.versionAtLeast release_version "15" then
         "${finalAttrs.src.name}/runtimes"
       else
-        "${finalAttrs.src.name}/${finalAttrs.pname}";
+        "${finalAttrs.src.name}/libunwind";
 
     outputs = [
       "out"
