From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.lld: move post patch
Date: Mon, 31 Mar 2025 04:18:37 +0000
Message-ID: <394791.patch.e1918eafa471@nixpkgs.nixlore.dev>
In-Reply-To: <394791@nixpkgs.nixlore.dev>
References: <394791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394791/commits/e1918eafa471c87cd0382c1be253215bd06a0e9a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lld/default.nix         | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index b64fe97088fb..f62ec76e35f6 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -15,13 +15,7 @@
 , getVersionFile
 , fetchpatch
 }:
-stdenv.mkDerivation (finalAttrs:
-let
-  postPatch = lib.optionalString (lib.versionOlder release_version "14") ''
-    substituteInPlace MachO/CMakeLists.txt --replace-fail \
-      '(''${LLVM_MAIN_SRC_DIR}/' '(../'
-  '';
-in {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lld";
   inherit version;
 
@@ -69,6 +63,11 @@ in {
     "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.tblgen}/bin/llvm-tblgen"
   ] ++ devExtraCmakeFlags;
 
+  postPatch = lib.optionalString (lib.versionOlder release_version "14") ''
+    substituteInPlace MachO/CMakeLists.txt --replace-fail \
+      '(''${LLVM_MAIN_SRC_DIR}/' '(../'
+  '';
+
   # Musl's default stack size is too small for lld to be able to link Firefox.
   LDFLAGS = lib.optionalString stdenv.hostPlatform.isMusl "-Wl,-z,stack-size=2097152";
 
@@ -86,4 +85,4 @@ in {
       of several different linkers.
     '';
   };
-} // (lib.optionalAttrs (postPatch != "") { inherit postPatch; }))
+})
