From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: move pname
Date: Sun, 30 Mar 2025 05:43:13 +0000
Message-ID: <394532.patch.bb4e4d1aa251@nixpkgs.nixlore.dev>
In-Reply-To: <394532@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532/commits/bb4e4d1aa25165ec857eea1b38a145653dd2571b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/clang/default.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 1c07899d591f..7004c56065d3 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -21,22 +21,21 @@
 }:
 
 let
-  pname = "clang";
-
   self = stdenv.mkDerivation (finalAttrs: rec {
-    inherit pname version;
+    pname = "clang";
+    inherit version;
 
     src = if monorepoSrc != null then
-      runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
+      runCommand "clang-src-${version}" { inherit (monorepoSrc) passthru; } (''
         mkdir -p "$out"
       '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
         cp -r ${monorepoSrc}/cmake "$out"
       '' + ''
-        cp -r ${monorepoSrc}/${pname} "$out"
+        cp -r ${monorepoSrc}/clang "$out"
         cp -r ${monorepoSrc}/clang-tools-extra "$out"
       '') else src;
 
-    sourceRoot = "${src.name}/${pname}";
+    sourceRoot = "${src.name}/clang";
 
     patches =
       [
