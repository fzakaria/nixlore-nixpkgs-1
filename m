From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mmseqs2: enable cuda support
Date: Thu, 05 Dec 2024 10:50:25 +0000
Message-ID: <362040.patch.a29846ad2be2@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/a29846ad2be290360f6ac2cb33e253b9261e2b30
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mmseqs2/default.nix       | 40 +++++++++++++------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 35ae0d194992..63e44645a813 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   stdenv,
   fetchFromGitHub,
   cmake,
@@ -10,6 +11,8 @@
   enableSse4_1 ? stdenv.hostPlatform.sse4_1Support,
   enableMpi ? false,
   mpi,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
   openmp,
   zlib,
   bzip2,
@@ -26,18 +29,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    xxd
-    perl
-    installShellFiles
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      xxd
+      perl
+      installShellFiles
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_nvcc
+    ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "HAVE_AVX2" enableAvx2)
-    (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
-    (lib.cmakeBool "HAVE_MPI" enableMpi)
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "HAVE_AVX2" enableAvx2)
+      (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
+      (lib.cmakeBool "HAVE_MPI" enableMpi)
+    ]
+    ++ lib.optionals cudaSupport [
+      (lib.cmakeBool "ENABLE_CUDA" true)
+      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+    ];
 
   buildInputs =
     lib.optionals stdenv.cc.isClang [
@@ -45,7 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
       bzip2
     ]
-    ++ lib.optional enableMpi mpi;
+    ++ lib.optional enableMpi mpi
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_cudart
+      cudaPackages.cuda_cccl
+    ];
 
   postInstall = ''
     installShellCompletion --bash --cmd mmseqs $out/util/bash-completion.sh
