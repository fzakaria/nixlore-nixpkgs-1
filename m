From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: drop rec
Date: Sun, 30 Mar 2025 05:43:15 +0000
Message-ID: <394532.patch.b59bc5e78fbc@nixpkgs.nixlore.dev>
In-Reply-To: <394532@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532/commits/b59bc5e78fbc7ba93093055c4603425798b441c9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 5319b6baa2f9..28c6cd169a17 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -21,7 +21,7 @@
 }:
 
 let
-  self = stdenv.mkDerivation (finalAttrs: rec {
+  self = stdenv.mkDerivation (finalAttrs: {
     pname = "clang";
     inherit version;
 
@@ -35,7 +35,7 @@ let
         cp -r ${monorepoSrc}/clang-tools-extra "$out"
       '') else src;
 
-    sourceRoot = "${src.name}/clang";
+    sourceRoot = "${finalAttrs.src.name}/clang";
 
     patches =
       [
