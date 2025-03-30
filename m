From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: move src
Date: Sun, 30 Mar 2025 05:43:11 +0000
Message-ID: <394532.patch.875936c48762@nixpkgs.nixlore.dev>
In-Reply-To: <394532@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532/commits/875936c48762bffd86b9c7a997ba1c3a5d1ae933
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/clang/default.nix   | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 5c6f20a2e210..0086531fb8de 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -23,20 +23,18 @@
 let
   pname = "clang";
 
-  src' = if monorepoSrc != null then
-    runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
-      mkdir -p "$out"
-    '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
-      cp -r ${monorepoSrc}/cmake "$out"
-    '' + ''
-      cp -r ${monorepoSrc}/${pname} "$out"
-      cp -r ${monorepoSrc}/clang-tools-extra "$out"
-    '') else src;
-
   self = stdenv.mkDerivation (finalAttrs: rec {
     inherit pname version;
 
-    src = src';
+    src = if monorepoSrc != null then
+      runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
+        mkdir -p "$out"
+      '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
+        cp -r ${monorepoSrc}/cmake "$out"
+      '' + ''
+        cp -r ${monorepoSrc}/${pname} "$out"
+        cp -r ${monorepoSrc}/clang-tools-extra "$out"
+      '') else src;
 
     sourceRoot = "${src.name}/${pname}";
 
