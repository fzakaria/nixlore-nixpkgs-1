From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] spirv-llvm-translator: drop llvm 11 support
Date: Wed, 23 Apr 2025 16:23:48 +0000
Message-ID: <401171.patch.76f27bb44c2c@nixpkgs.nixlore.dev>
In-Reply-To: <401171@nixpkgs.nixlore.dev>
References: <401171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401171/commits/76f27bb44c2cf253caf5c3fd101b64648a18306a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer exists in nixpkgs
---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 157ff8c558de..ba5aa4808a4a 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -53,12 +53,6 @@ let
         rev = "9df26b6af308cb834a4013deb8094f386f29accd";
         hash = "sha256-8VRQwXFbLcYgHtWKs73yuTsy2kkCgYgPqD+W/GPy1BM=";
       }
-    else if llvmMajor == "11" then
-      {
-        version = "11.0.0+unstable-2022-05-04";
-        rev = "4ef524240833abfeee1c5b9fff6b1bd53f4806b3"; # 267 commits ahead of v11.0.0
-        hash = "sha256-NoIoa20+2sH41rEnr8lsMhtfesrtdPINiXtUnxYVm8s=";
-      }
     else
       throw "Incompatible LLVM version.";
 in
@@ -126,8 +120,8 @@ stdenv.mkDerivation {
       "-DLLVM_SPIRV_BUILD_EXTERNAL=YES"
       # RPATH of binary /nix/store/.../bin/llvm-spirv contains a forbidden reference to /build/
       "-DCMAKE_SKIP_BUILD_RPATH=ON"
+      "-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=${spirv-headers.src}"
     ]
-    ++ lib.optional (llvmMajor != "11") "-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=${spirv-headers.src}"
     ++ lib.optional (llvmMajor == "19") "-DBASE_LLVM_VERSION=${lib.versions.majorMinor llvm.version}.0";
 
   # FIXME: CMake tries to run "/llvm-lit" which of course doesn't exist
