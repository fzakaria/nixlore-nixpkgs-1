From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: drop base name
Date: Sun, 30 Mar 2025 06:27:29 +0000
Message-ID: <394539.patch.9625613eeb8c@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/9625613eeb8cca70e7a4d60fca37f3cfe81fde73
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix        | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index b86486ed38b2..6b486d88cb50 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -48,12 +48,11 @@ let
   inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
 
-  baseName = "compiler-rt";
-  pname = baseName + lib.optionalString (haveLibc) "-libc";
+  pname = "compiler-rt${lib.optionalString (haveLibc) "-libc"}";
 
   src' =
     if monorepoSrc != null then
-      runCommand "${baseName}-src-${version}" { inherit (monorepoSrc) passthru; } (
+      runCommand "compiler-rt-src-${version}" { inherit (monorepoSrc) passthru; } (
         ''
           mkdir -p "$out"
         ''
@@ -61,7 +60,7 @@ let
           cp -r ${monorepoSrc}/cmake "$out"
         ''
         + ''
-          cp -r ${monorepoSrc}/${baseName} "$out"
+          cp -r ${monorepoSrc}/compiler-rt "$out"
         ''
       )
     else
@@ -72,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
 
   src = src';
-  sourceRoot = "${finalAttrs.src.name}/${baseName}";
+  sourceRoot = "${finalAttrs.src.name}/compiler-rt";
 
   patches =
     lib.optional (lib.versionOlder release_version "15") (getVersionFile "compiler-rt/codesign.patch") # Revert compiler-rt commit that makes codesign mandatory
