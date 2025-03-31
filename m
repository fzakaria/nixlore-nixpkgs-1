From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.lld: move src
Date: Mon, 31 Mar 2025 04:18:36 +0000
Message-ID: <394791.patch.822c3a67892f@nixpkgs.nixlore.dev>
In-Reply-To: <394791@nixpkgs.nixlore.dev>
References: <394791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394791/commits/822c3a67892f277e31586ab61d2821fc5db0006e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lld/default.nix     | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index df7fb6912d41..b64fe97088fb 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -17,7 +17,15 @@
 }:
 stdenv.mkDerivation (finalAttrs:
 let
-  src' =
+  postPatch = lib.optionalString (lib.versionOlder release_version "14") ''
+    substituteInPlace MachO/CMakeLists.txt --replace-fail \
+      '(''${LLVM_MAIN_SRC_DIR}/' '(../'
+  '';
+in {
+  pname = "lld";
+  inherit version;
+
+  src =
     if monorepoSrc != null then
       runCommand "lld-src-${version}" { inherit (monorepoSrc) passthru; } (''
         mkdir -p "$out"
@@ -30,16 +38,6 @@ let
         mkdir -p "$out/llvm"
       '') else src;
 
-  postPatch = lib.optionalString (lib.versionOlder release_version "14") ''
-    substituteInPlace MachO/CMakeLists.txt --replace-fail \
-      '(''${LLVM_MAIN_SRC_DIR}/' '(../'
-  '';
-in {
-  pname = "lld";
-  inherit version;
-
-  src = src';
-
   sourceRoot = "${finalAttrs.src.name}/lld";
 
   patches =
