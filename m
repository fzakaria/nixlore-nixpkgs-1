From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.openmp: fix cross build
Date: Mon, 20 Jan 2025 08:11:58 +0000
Message-ID: <375277.patch.261db7efdc49@nixpkgs.nixlore.dev>
In-Reply-To: <375277@nixpkgs.nixlore.dev>
References: <375277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375277/commits/261db7efdc493542cc868e39c602d86658e8080a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/openmp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 68c50e06abd3..52e04dd03abc 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -14,6 +14,7 @@
 , clang-unwrapped
 , perl
 , pkg-config
+, python3
 , version
 , devExtraCmakeFlags ? []
 }:
@@ -45,6 +46,7 @@ stdenv.mkDerivation (rec {
 
   nativeBuildInputs = [
     cmake
+    python3.pythonOnBuildForHost
   ] ++ lib.optionals (lib.versionAtLeast release_version "15") [
     ninja
   ] ++ [ perl ] ++ lib.optionals (lib.versionAtLeast release_version "14") [
@@ -53,6 +55,7 @@ stdenv.mkDerivation (rec {
 
   buildInputs = [
     (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)
+    python3
   ];
 
   cmakeFlags = lib.optionals (lib.versions.major release_version == "13") [
