From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.openmp: use lib.cmake functions
Date: Mon, 31 Mar 2025 04:25:57 +0000
Message-ID: <394793.patch.6ad19b4af33e@nixpkgs.nixlore.dev>
In-Reply-To: <394793@nixpkgs.nixlore.dev>
References: <394793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394793/commits/6ad19b4af33e35a286eea67d7b40711b869646f1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/openmp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index e28c07efcae1..bee2a700eb02 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -88,11 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
     (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
   ] ++ lib.optionals (lib.versions.major release_version == "13") [
-    "-DLIBOMPTARGET_BUILD_AMDGCN_BCLIB=OFF" # Building the AMDGCN device RTL fails
+    (lib.cmakeBool "LIBOMPTARGET_BUILD_AMDGCN_BCLIB" false) # Building the AMDGCN device RTL fails
   ] ++ lib.optionals (lib.versionAtLeast release_version "14") [
-    "-DCLANG_TOOL=${clang-unwrapped}/bin/clang"
-    "-DOPT_TOOL=${llvm}/bin/opt"
-    "-DLINK_TOOL=${llvm}/bin/llvm-link"
+    (lib.cmakeFeature "CLANG_TOOL" "${clang-unwrapped}/bin/clang")
+    (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
+    (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
   ] ++ devExtraCmakeFlags;
 
   meta = llvm_meta // {
