From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.lld: move pname
Date: Mon, 31 Mar 2025 04:18:35 +0000
Message-ID: <394791.patch.acbe489979ed@nixpkgs.nixlore.dev>
In-Reply-To: <394791@nixpkgs.nixlore.dev>
References: <394791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394791/commits/acbe489979ed41e79018aa677848029eb678924f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lld/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 4db59e081ac2..df7fb6912d41 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -15,8 +15,8 @@
 , getVersionFile
 , fetchpatch
 }:
+stdenv.mkDerivation (finalAttrs:
 let
-  pname = "lld";
   src' =
     if monorepoSrc != null then
       runCommand "lld-src-${version}" { inherit (monorepoSrc) passthru; } (''
@@ -24,7 +24,7 @@ let
       '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
         cp -r ${monorepoSrc}/cmake "$out"
       '' + ''
-        cp -r ${monorepoSrc}/${pname} "$out"
+        cp -r ${monorepoSrc}/lld "$out"
         mkdir -p "$out/libunwind"
         cp -r ${monorepoSrc}/libunwind/include "$out/libunwind"
         mkdir -p "$out/llvm"
@@ -34,13 +34,13 @@ let
     substituteInPlace MachO/CMakeLists.txt --replace-fail \
       '(''${LLVM_MAIN_SRC_DIR}/' '(../'
   '';
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
+in {
+  pname = "lld";
+  inherit version;
 
   src = src';
 
-  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+  sourceRoot = "${finalAttrs.src.name}/lld";
 
   patches =
     [ (getVersionFile "lld/gnu-install-dirs.patch") ]
