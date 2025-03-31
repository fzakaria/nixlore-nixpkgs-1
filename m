From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.openmp: move src
Date: Mon, 31 Mar 2025 04:25:55 +0000
Message-ID: <394793.patch.1fe144b007cd@nixpkgs.nixlore.dev>
In-Reply-To: <394793@nixpkgs.nixlore.dev>
References: <394793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394793/commits/1fe144b007cd58a88ec9fae3803aa071442f5f32
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/openmp/default.nix        | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 81525e4afe9e..767e1d069122 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -24,9 +24,11 @@
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
 
-stdenv.mkDerivation (finalAttrs:
-let
-  src' =
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openmp";
+  inherit version;
+
+  src =
     if monorepoSrc != null then
       runCommand "openmp-src-${version}" { inherit (monorepoSrc) passthru; } (''
         mkdir -p "$out"
@@ -35,11 +37,6 @@ let
       '' + ''
         cp -r ${monorepoSrc}/openmp "$out"
       '') else src;
-in {
-  pname = "openmp";
-  inherit version;
-
-  src = src';
 
   sourceRoot = "${finalAttrs.src.name}/openmp";
 
