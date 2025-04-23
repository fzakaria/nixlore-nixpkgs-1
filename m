From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-graphics-compiler: 2.8.3 -> 2.10.8
Date: Wed, 23 Apr 2025 14:49:17 +0000
Message-ID: <401140.patch.6c0f086621ed@nixpkgs.nixlore.dev>
In-Reply-To: <401140@nixpkgs.nixlore.dev>
References: <401140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401140/commits/6c0f086621ed585a9ec2ee326a8bc1693f7294eb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/v2.10.8
---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index b8e63635ac24..41661f41af7a 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -8,7 +8,7 @@
   bison,
   flex,
   intel-compute-runtime,
-  llvmPackages_14,
+  llvmPackages_15,
   opencl-clang,
   python3,
   spirv-tools,
@@ -26,8 +26,8 @@ let
     hash = "sha256-dSK+kNEZoF4bBx24S0No9aZLZiHK0U9TR1jRyEBL+2U=";
   };
 
-  inherit (llvmPackages_14) lld llvm;
-  inherit (if buildWithPatches then opencl-clang else llvmPackages_14) clang libclang;
+  inherit (llvmPackages_15) lld llvm;
+  inherit (if buildWithPatches then opencl-clang else llvmPackages_15) clang libclang;
   spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
 
   # Handholding the braindead build script
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.8.3";
+  version = "2.10.8";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-graphics-compiler";
     tag = "v${version}";
-    hash = "sha256-1YzvzVmMW5s4keQfa7r6xfyVg7RWSdKNgBtdTN6SADg=";
+    hash = "sha256-BFEl2LiaGRZXnQtOTEY/86ymKuQO3QN4HPbwHsdSZMs=";
   };
 
   postPatch = ''
