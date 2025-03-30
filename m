From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: use final attrs
Date: Sun, 30 Mar 2025 06:27:28 +0000
Message-ID: <394539.patch.8b99e1d647a1@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/8b99e1d647a11b80d942a79a01434e7e3ca9ec9b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 3c07e8c5ab0a..b86486ed38b2 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -68,11 +68,11 @@ let
       src;
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
 
   src = src';
-  sourceRoot = "${src'.name}/${baseName}";
+  sourceRoot = "${finalAttrs.src.name}/${baseName}";
 
   patches =
     lib.optional (lib.versionOlder release_version "15") (getVersionFile "compiler-rt/codesign.patch") # Revert compiler-rt commit that makes codesign mandatory
@@ -369,4 +369,4 @@ stdenv.mkDerivation {
       # `enable_execute_stack.c` Also doesn't sound like something WASM would support.
       || (stdenv.hostPlatform.isWasm && haveLibc);
   };
-}
+})
