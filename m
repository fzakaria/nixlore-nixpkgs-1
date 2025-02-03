From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oclgrind: bump to llvm 13
Date: Mon, 03 Feb 2025 06:37:45 +0000
Message-ID: <379027.patch.6162e12e3add@nixpkgs.nixlore.dev>
In-Reply-To: <379027@nixpkgs.nixlore.dev>
References: <379027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379027/commits/6162e12e3add23a347bfe55e1f890b64f342c4f6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oclgrind/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
index 6a16389664a1..4e21f36a6652 100644
--- a/pkgs/by-name/oc/oclgrind/package.nix
+++ b/pkgs/by-name/oc/oclgrind/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  llvmPackages_12,
+  llvmPackages_13,
   readline,
   python3,
 }:
@@ -22,13 +22,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   nativeCheckInputs = [ python3 ];
   buildInputs = [
-    llvmPackages_12.llvm
-    llvmPackages_12.clang-unwrapped
+    llvmPackages_13.llvm
+    llvmPackages_13.clang-unwrapped
     readline
   ];
 
   cmakeFlags = [
-    "-DCLANG_ROOT=${llvmPackages_12.clang-unwrapped}"
+    "-DCLANG_ROOT=${llvmPackages_13.clang-unwrapped}"
+    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
   ];
 
   meta = with lib; {
