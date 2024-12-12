From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] rocmPackages_6.clang-ocl: Drop it
Date: Thu, 12 Dec 2024 01:59:16 +0000
Message-ID: <364423.patch.37a9517056d5@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/37a9517056d59abeabdf24edf2c055596a7f803a
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been deprecated.
---
 .../rocm-modules/6/clang-ocl/default.nix      | 42 -------------------
 pkgs/development/rocm-modules/6/default.nix   |  7 +---
 2 files changed, 2 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/6/clang-ocl/default.nix

diff --git a/pkgs/development/rocm-modules/6/clang-ocl/default.nix b/pkgs/development/rocm-modules/6/clang-ocl/default.nix
deleted file mode 100644
index d6850eccd9b0..000000000000
--- a/pkgs/development/rocm-modules/6/clang-ocl/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rocmUpdateScript
-, cmake
-, rocm-cmake
-, rocm-device-libs
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clang-ocl";
-  version = "6.1.2";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "clang-ocl";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-rf40IXxJH6ZppgIXLOtvwj/B26as3CjlopS/Qx7exJ8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    rocm-cmake
-  ];
-
-  buildInputs = [ rocm-device-libs ];
-
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    owner = finalAttrs.src.owner;
-    repo = finalAttrs.src.repo;
-  };
-
-  meta = with lib; {
-    description = "OpenCL compilation with clang compiler";
-    homepage = "https://github.com/ROCm/clang-ocl";
-    license = with licenses; [ mit ];
-    maintainers = teams.rocm.members;
-    platforms = platforms.linux;
-    broken = versions.minor finalAttrs.version != versions.minor stdenv.cc.version || versionAtLeast finalAttrs.version "7.0.0";
-  };
-})
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 167a9520be05..08d9062cd22a 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -60,10 +60,7 @@ in rec {
     stdenv = llvm.rocmClangStdenv;
   };
 
-  clang-ocl = callPackage ./clang-ocl {
-    inherit rocmUpdateScript rocm-cmake rocm-device-libs;
-    stdenv = llvm.rocmClangStdenv;
-  };
+  clang-ocl = throw "clang-ocl has been deprecated";
 
   # Unfree
   hsa-amd-aqlprofile-bin = callPackage ./hsa-amd-aqlprofile-bin {
@@ -260,7 +257,7 @@ in rec {
   };
 
   miopen = callPackage ./miopen {
-    inherit rocmUpdateScript rocm-cmake rocblas clang-ocl composable_kernel rocm-comgr clr rocm-docs-core half roctracer;
+    inherit rocmUpdateScript rocm-cmake rocblas composable_kernel rocm-comgr clr rocm-docs-core half roctracer;
     inherit (llvm) clang-tools-extra;
     stdenv = llvm.rocmClangStdenv;
     rocmlir = rocmlir-rock;
