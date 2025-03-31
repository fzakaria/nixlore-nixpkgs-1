From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.openmp: use final attrs instead of rec
Date: Mon, 31 Mar 2025 04:25:53 +0000
Message-ID: <394793.patch.cbcb62a69e50@nixpkgs.nixlore.dev>
In-Reply-To: <394793@nixpkgs.nixlore.dev>
References: <394793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394793/commits/cbcb62a69e5095e9c883b9cdedb17c6fd68c957a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/openmp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 2e04551a3f7b..44a9597e7fd4 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -36,12 +36,12 @@ let
         cp -r ${monorepoSrc}/${pname} "$out"
       '') else src;
 in
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
 
   src = src';
 
-  sourceRoot = "${src.name}/${pname}";
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
 
   outputs = [ "out" ]
     ++ lib.optionals (lib.versionAtLeast release_version "14") [ "dev" ];
