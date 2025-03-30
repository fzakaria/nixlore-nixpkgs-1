From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: no toplevel let
Date: Sun, 30 Mar 2025 05:43:16 +0000
Message-ID: <394532.patch.47e8034732f1@nixpkgs.nixlore.dev>
In-Reply-To: <394532@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532/commits/47e8034732f176a1fb6322ee97b879adb153898d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 28c6cd169a17..a9ca2afbaeed 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -19,9 +19,7 @@
 , getVersionFile
 , fetchpatch
 }:
-
-let
-  self = stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
     pname = "clang";
     inherit version;
 
@@ -281,5 +279,4 @@ let
     '';
   } else {
     ninjaFlags = [ "docs-clang-man" ];
-  })));
-in self
+  })))
