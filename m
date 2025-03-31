From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libclc: use final attrs instead of rec
Date: Mon, 31 Mar 2025 04:39:42 +0000
Message-ID: <394796.patch.6f3d88dc741f@nixpkgs.nixlore.dev>
In-Reply-To: <394796@nixpkgs.nixlore.dev>
References: <394796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394796/commits/6f3d88dc741f6a4661cb0828549b700a75df1676
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libclc.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libclc.nix b/pkgs/development/compilers/llvm/common/libclc.nix
index f3828cd0b0ff..73fe3b728a72 100644
--- a/pkgs/development/compilers/llvm/common/libclc.nix
+++ b/pkgs/development/compilers/llvm/common/libclc.nix
@@ -26,11 +26,11 @@ let
     ln -s "${lib.getExe' buildLlvmTools.clang.cc "clang"}" "$out"/bin
   '';
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libclc";
   inherit version;
 
-  src = runCommand "${pname}-src-${version}" { inherit (monorepoSrc) passthru; } (
+  src = runCommand "libclc-src-${version}" { inherit (monorepoSrc) passthru; } (
     ''
       mkdir -p "$out"
     ''
@@ -38,11 +38,11 @@ stdenv.mkDerivation rec {
       cp -r ${monorepoSrc}/cmake "$out"
     ''
     + ''
-      cp -r ${monorepoSrc}/${pname} "$out"
+      cp -r ${monorepoSrc}/libclc "$out"
     ''
   );
 
-  sourceRoot = "${src.name}/${pname}";
+  sourceRoot = "${finalAttrs.src.name}/libclc";
 
   outputs = [
     "out"
@@ -114,4 +114,4 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     platforms = platforms.all;
   };
-}
+})
