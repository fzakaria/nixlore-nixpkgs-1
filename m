From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pocl: migrate to lib.cmakeBool and lib.cmakeFeature
Date: Mon, 14 Apr 2025 19:45:22 +0000
Message-ID: <398653.patch.e98be5f86aaf@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653/commits/e98be5f86aafd8ead5f42923e3e519aae7b8a3a8
X-GitHub-Login: qbisi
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
