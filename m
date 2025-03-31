From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.openmp: move pname
Date: Mon, 31 Mar 2025 04:25:54 +0000
Message-ID: <394793.patch.5a0e173649e8@nixpkgs.nixlore.dev>
In-Reply-To: <394793@nixpkgs.nixlore.dev>
References: <394793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394793/commits/5a0e173649e8d18f3c1716d312a62a3edd29582a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/openmp/default.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 44a9597e7fd4..81525e4afe9e 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -24,24 +24,24 @@
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
 
+stdenv.mkDerivation (finalAttrs:
 let
-  pname = "openmp";
   src' =
     if monorepoSrc != null then
-      runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (''
+      runCommand "openmp-src-${version}" { inherit (monorepoSrc) passthru; } (''
         mkdir -p "$out"
       '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
         cp -r ${monorepoSrc}/cmake "$out"
       '' + ''
-        cp -r ${monorepoSrc}/${pname} "$out"
+        cp -r ${monorepoSrc}/openmp "$out"
       '') else src;
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
+in {
+  pname = "openmp";
+  inherit version;
 
   src = src';
 
-  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
+  sourceRoot = "${finalAttrs.src.name}/openmp";
 
   outputs = [ "out" ]
     ++ lib.optionals (lib.versionAtLeast release_version "14") [ "dev" ];
