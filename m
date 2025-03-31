From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libcxx: use final attrs instead of rec
Date: Mon, 31 Mar 2025 03:47:59 +0000
Message-ID: <394784.patch.254b47f95c07@nixpkgs.nixlore.dev>
In-Reply-To: <394784@nixpkgs.nixlore.dev>
References: <394784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394784/commits/254b47f95c0724f9a32744b000a42483862accc9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index d46e04ed4c65..bdc8a08cdd3c 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -118,7 +118,7 @@ let
 
 in
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version cmakeFlags;
 
   src = src';
@@ -226,5 +226,5 @@ stdenv.mkDerivation (rec {
     cd runtimes
   '';
 } else {
-  sourceRoot = "${src'.name}/runtimes";
+  sourceRoot = "${finalAttrs.src.name}/runtimes";
 }))
