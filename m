From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] pocl: migrate to lib.cmakeBool and lib.cmakeFeature
Date: Tue, 22 Apr 2025 01:04:04 +0000
Message-ID: <400707.patch.7a9e0eaa6ac1@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/7a9e0eaa6ac1304d0268311122a60386233b6869
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index fa3280629268..54206adf201b 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -60,21 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags =
     [
       # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
-      "-DSTATIC_LLVM=ON"
-      "-DENABLE_POCL_BUILDING=OFF"
-      "-DPOCL_ICD_ABSOLUTE_PATH=ON"
-      "-DENABLE_ICD=ON"
-      "-DCLANG=${clangWrapped}/bin/clang"
-      "-DCLANGXX=${clangWrapped}/bin/clang++"
-      "-DENABLE_REMOTE_CLIENT=ON"
-      "-DENABLE_REMOTE_SERVER=ON"
+      (lib.cmakeBool "STATIC_LLVM" true)
+      (lib.cmakeBool "ENABLE_POCL_BUILDING" false)
+      (lib.cmakeBool "POCL_ICD_ABSOLUTE_PATH" true)
+      (lib.cmakeBool "ENABLE_ICD" true)
+      (lib.cmakeBool "ENABLE_REMOTE_CLIENT" true)
+      (lib.cmakeBool "ENABLE_REMOTE_SERVER" true)
+      (lib.cmakeFeature "CLANG" "${clangWrapped}/bin/clang")
+      (lib.cmakeFeature "CLANGXX" "${clangWrapped}/bin/clang++")
     ]
     # Only x86_64 supports "distro" which allows runtime detection of SSE/AVX
     ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-      "-DKERNELLIB_HOST_CPU_VARIANTS=distro"
+      (lib.cmakeFeature "KERNELLIB_HOST_CPU_VARIANTS" "distro")
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
-      "-DLLC_HOST_CPU=generic"
+      (lib.cmakeFeature "LLC_HOST_CPU" "generic")
     ];
 
   nativeBuildInputs = [
