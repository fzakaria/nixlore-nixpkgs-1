From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pocl: setting KERNELLIB_HOST_CPU_VARIANTS=distro on x86_64 only
Date: Mon, 14 Apr 2025 19:45:21 +0000
Message-ID: <398653.patch.6008f2b18582@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653/commits/6008f2b18582fd04daa237bade43a5e75e90d93d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 4d078cb2fb74..fa3280629268 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -57,18 +57,25 @@ stdenv.mkDerivation (finalAttrs: {
       "static_cast<size_t>(Dev.getInfo<CL_DEVICE_GLOBAL_MEM_SIZE>())"
   '';
 
-  cmakeFlags = [
-    "-DKERNELLIB_HOST_CPU_VARIANTS=distro"
-    # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
-    "-DSTATIC_LLVM=ON"
-    "-DENABLE_POCL_BUILDING=OFF"
-    "-DPOCL_ICD_ABSOLUTE_PATH=ON"
-    "-DENABLE_ICD=ON"
-    "-DCLANG=${clangWrapped}/bin/clang"
-    "-DCLANGXX=${clangWrapped}/bin/clang++"
-    "-DENABLE_REMOTE_CLIENT=ON"
-    "-DENABLE_REMOTE_SERVER=ON"
-  ];
+  cmakeFlags =
+    [
+      # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
+      "-DSTATIC_LLVM=ON"
+      "-DENABLE_POCL_BUILDING=OFF"
+      "-DPOCL_ICD_ABSOLUTE_PATH=ON"
+      "-DENABLE_ICD=ON"
+      "-DCLANG=${clangWrapped}/bin/clang"
+      "-DCLANGXX=${clangWrapped}/bin/clang++"
+      "-DENABLE_REMOTE_CLIENT=ON"
+      "-DENABLE_REMOTE_SERVER=ON"
+    ]
+    # Only x86_64 supports "distro" which allows runtime detection of SSE/AVX
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      "-DKERNELLIB_HOST_CPU_VARIANTS=distro"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
+      "-DLLC_HOST_CPU=generic"
+    ];
 
   nativeBuildInputs = [
     cmake
