From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] mmseqs2: move to pkgs/by-name/mm/mmseqs2
Date: Thu, 05 Dec 2024 10:50:28 +0000
Message-ID: <362040.patch.c84109b09937@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/c84109b099378bd08482978bb03097bcfb06a0c8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mmseqs2/default.nix       | 87 -------------------
 pkgs/by-name/mm/mmseqs2/package.nix           | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 87 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/mmseqs2/default.nix
 create mode 100644 pkgs/by-name/mm/mmseqs2/package.nix

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
deleted file mode 100644
index 576ba0599174..000000000000
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  config,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  xxd,
-  perl,
-  installShellFiles,
-  enableAvx2 ? stdenv.hostPlatform.avx2Support,
-  enableSse4_1 ? stdenv.hostPlatform.sse4_1Support,
-  enableMpi ? false,
-  mpi,
-  cudaSupport ? config.cudaSupport,
-  cudaPackages,
-  openmp,
-  zlib,
-  bzip2,
-  pkgsStatic,
-}:
-let
-  # require static library, libzstd.a
-  inherit (pkgsStatic) zstd;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mmseqs2";
-  version = "16-747c6";
-
-  src = fetchFromGitHub {
-    owner = "soedinglab";
-    repo = "mmseqs2";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
-  };
-
-  nativeBuildInputs =
-    [
-      cmake
-      xxd
-      perl
-      installShellFiles
-      zstd
-    ]
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cuda_nvcc
-    ];
-
-  cmakeFlags =
-    [
-      (lib.cmakeBool "HAVE_AVX2" enableAvx2)
-      (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
-      (lib.cmakeBool "HAVE_MPI" enableMpi)
-      (lib.cmakeBool "USE_SYSTEM_ZSTD" true)
-      (lib.cmakeBool "HAVE_ARM8" stdenv.hostPlatform.isAarch64)
-    ]
-    ++ lib.optionals cudaSupport [
-      (lib.cmakeBool "ENABLE_CUDA" true)
-      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
-    ];
-
-  buildInputs =
-    lib.optionals stdenv.cc.isClang [
-      openmp
-      zlib
-      bzip2
-    ]
-    ++ lib.optional enableMpi mpi
-    ++ lib.optionals cudaSupport [
-      cudaPackages.cuda_cudart
-      cudaPackages.cuda_cccl
-    ];
-
-  postInstall = ''
-    installShellCompletion --bash --cmd mmseqs $out/util/bash-completion.sh
-    rm -r $out/util/
-  '';
-
-  meta = with lib; {
-    description = "Ultra fast and sensitive sequence search and clustering suite";
-    mainProgram = "mmseqs";
-    homepage = "https://mmseqs.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ natsukium ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
new file mode 100644
index 000000000000..ea16ae7f621f
--- /dev/null
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  config,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  xxd,
+  perl,
+  installShellFiles,
+  enableAvx2 ? stdenv.hostPlatform.avx2Support,
+  enableSse4_1 ? stdenv.hostPlatform.sse4_1Support,
+  enableMpi ? false,
+  mpi,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+  llvmPackages,
+  zlib,
+  bzip2,
+  pkgsStatic,
+}:
+let
+  # require static library, libzstd.a
+  inherit (pkgsStatic) zstd;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mmseqs2";
+  version = "16-747c6";
+
+  src = fetchFromGitHub {
+    owner = "soedinglab";
+    repo = "mmseqs2";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      xxd
+      perl
+      installShellFiles
+      zstd
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_nvcc
+    ];
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "HAVE_AVX2" enableAvx2)
+      (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
+      (lib.cmakeBool "HAVE_MPI" enableMpi)
+      (lib.cmakeBool "USE_SYSTEM_ZSTD" true)
+      (lib.cmakeBool "HAVE_ARM8" stdenv.hostPlatform.isAarch64)
+    ]
+    ++ lib.optionals cudaSupport [
+      (lib.cmakeBool "ENABLE_CUDA" true)
+      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+    ];
+
+  buildInputs =
+    lib.optionals stdenv.cc.isClang [
+      llvmPackages.openmp
+      zlib
+      bzip2
+    ]
+    ++ lib.optional enableMpi mpi
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_cudart
+      cudaPackages.cuda_cccl
+    ];
+
+  postInstall = ''
+    installShellCompletion --bash --cmd mmseqs $out/util/bash-completion.sh
+    rm -r $out/util/
+  '';
+
+  meta = with lib; {
+    description = "Ultra fast and sensitive sequence search and clustering suite";
+    mainProgram = "mmseqs";
+    homepage = "https://mmseqs.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2a1810377b4..6db3c2c4bbcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17442,10 +17442,6 @@ with pkgs;
     inherit (perlPackages) perl TextFormat;
   };
 
-  mmseqs2 = callPackage ../applications/science/biology/mmseqs2 {
-    inherit (llvmPackages) openmp;
-  };
-
   obitools3 = callPackage ../applications/science/biology/obitools/obitools3.nix { };
 
   raxml-mpi = raxml.override { useMpi = true; };
