From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] suitesparse_4_4: drop
Date: Sat, 17 May 2025 14:49:38 +0000
Message-ID: <408002.patch.b35a68176286@nixpkgs.nixlore.dev>
In-Reply-To: <408002@nixpkgs.nixlore.dev>
References: <408002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408002/commits/b35a681762866b073ea4db721884453c6ad2bc6f
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer have dependencies on this old version of suitesparse from 2019.
---
 .../science/math/suitesparse/4.4.nix          | 118 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 pkgs/top-level/release-alternatives.nix       |   2 -
 4 files changed, 1 insertion(+), 121 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/suitesparse/4.4.nix

diff --git a/pkgs/development/libraries/science/math/suitesparse/4.4.nix b/pkgs/development/libraries/science/math/suitesparse/4.4.nix
deleted file mode 100644
index 98a1d4599f4c..000000000000
--- a/pkgs/development/libraries/science/math/suitesparse/4.4.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gfortran,
-  blas,
-  lapack,
-  config,
-  enableCuda ? config.cudaSupport,
-  cudatoolkit,
-}:
-
-let
-  int_t = if blas.isILP64 then "int64_t" else "int32_t";
-  SHLIB_EXT = stdenv.hostPlatform.extensions.sharedLibrary;
-in
-stdenv.mkDerivation rec {
-  version = "4.4.4";
-  pname = "suitesparse";
-
-  src = fetchurl {
-    url = "http://faculty.cse.tamu.edu/davis/SuiteSparse/SuiteSparse-${version}.tar.gz";
-    sha256 = "1zdn1y0ij6amj7smmcslkqgbqv9yy5cwmbyzqc9v6drzdzllgbpj";
-  };
-
-  preConfigure =
-    ''
-      mkdir -p $out/lib
-      mkdir -p $out/include
-
-      sed -i "SuiteSparse_config/SuiteSparse_config.mk" \
-          -e 's/METIS .*$/METIS =/' \
-          -e 's/METIS_PATH .*$/METIS_PATH =/' \
-          -e '/CHOLMOD_CONFIG/ s/$/-DNPARTITION -DLONGBLAS=${int_t}/' \
-          -e '/UMFPACK_CONFIG/ s/$/-DLONGBLAS=${int_t}/'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      sed -i "SuiteSparse_config/SuiteSparse_config.mk" \
-          -e 's/^[[:space:]]*\(LIB = -lm\) -lrt/\1/'
-    ''
-    + lib.optionalString enableCuda ''
-      sed -i "SuiteSparse_config/SuiteSparse_config.mk" \
-          -e 's|^[[:space:]]*\(CUDA_ROOT     =\)|CUDA_ROOT = ${cudatoolkit}|' \
-          -e 's|^[[:space:]]*\(GPU_BLAS_PATH =\)|GPU_BLAS_PATH = $(CUDA_ROOT)|' \
-          -e 's|^[[:space:]]*\(GPU_CONFIG    =\)|GPU_CONFIG = -I$(CUDA_ROOT)/include -DGPU_BLAS -DCHOLMOD_OMP_NUM_THREADS=$(NIX_BUILD_CORES) |' \
-          -e 's|^[[:space:]]*\(CUDA_PATH     =\)|CUDA_PATH = $(CUDA_ROOT)|' \
-          -e 's|^[[:space:]]*\(CUDART_LIB    =\)|CUDART_LIB = $(CUDA_ROOT)/lib64/libcudart.so|' \
-          -e 's|^[[:space:]]*\(CUBLAS_LIB    =\)|CUBLAS_LIB = $(CUDA_ROOT)/lib64/libcublas.so|' \
-          -e 's|^[[:space:]]*\(CUDA_INC_PATH =\)|CUDA_INC_PATH = $(CUDA_ROOT)/include/|' \
-          -e 's|^[[:space:]]*\(NV20          =\)|NV20 = -arch=sm_20 -Xcompiler -fPIC|' \
-          -e 's|^[[:space:]]*\(NV30          =\)|NV30 = -arch=sm_30 -Xcompiler -fPIC|' \
-          -e 's|^[[:space:]]*\(NV35          =\)|NV35 = -arch=sm_35 -Xcompiler -fPIC|' \
-          -e 's|^[[:space:]]*\(NVCC          =\) echo|NVCC = $(CUDA_ROOT)/bin/nvcc|' \
-          -e 's|^[[:space:]]*\(NVCCFLAGS     =\)|NVCCFLAGS = $(NV20) -O3 -gencode=arch=compute_20,code=sm_20 -gencode=arch=compute_30,code=sm_30 -gencode=arch=compute_35,code=sm_35 -gencode=arch=compute_60,code=sm_60|'
-    '';
-
-  makeFlags = [
-    "PREFIX=\"$(out)\""
-    "INSTALL_LIB=$(out)/lib"
-    "INSTALL_INCLUDE=$(out)/include"
-    "BLAS=-lblas"
-    "LAPACK=-llapack"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin " -DNTIMER";
-
-  postInstall = ''
-    # Build and install shared library
-    (
-        cd "$(mktemp -d)"
-        for i in "$out"/lib/lib*.a; do
-          ar -x $i
-        done
-        ${if enableCuda then cudatoolkit else stdenv.cc.outPath}/bin/${
-          if enableCuda then "nvcc" else "cc"
-        } *.o ${
-          if stdenv.hostPlatform.isDarwin then "-dynamiclib" else "--shared"
-        } -o "$out/lib/libsuitesparse${SHLIB_EXT}" -lblas ${lib.optionalString enableCuda "-lcublas"}
-    )
-    for i in umfpack cholmod amd camd colamd spqr; do
-      ln -s libsuitesparse${SHLIB_EXT} "$out"/lib/lib$i${SHLIB_EXT}
-    done
-
-    # Install documentation
-    outdoc=$out/share/doc/suitesparse-${version}
-    mkdir -p $outdoc
-    cp -r AMD/Doc $outdoc/amd
-    cp -r BTF/Doc $outdoc/bft
-    cp -r CAMD/Doc $outdoc/camd
-    cp -r CCOLAMD/Doc $outdoc/ccolamd
-    cp -r CHOLMOD/Doc $outdoc/cholmod
-    cp -r COLAMD/Doc $outdoc/colamd
-    cp -r CXSparse/Doc $outdoc/cxsparse
-    cp -r KLU/Doc $outdoc/klu
-    cp -r LDL/Doc $outdoc/ldl
-    cp -r RBio/Doc $outdoc/rbio
-    cp -r SPQR/Doc $outdoc/spqr
-    cp -r UMFPACK/Doc $outdoc/umfpack
-  '';
-
-  nativeBuildInputs = [ gfortran ];
-  buildInputs = [
-    blas
-    lapack
-  ];
-
-  meta = with lib; {
-    homepage = "http://faculty.cse.tamu.edu/davis/suitesparse.html";
-    description = "Suite of sparse matrix algorithms";
-    license = with licenses; [
-      bsd2
-      gpl2Plus
-      lgpl21Plus
-    ];
-    maintainers = with maintainers; [ ttuegel ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d510ff5035d..09437a2a5707 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1770,6 +1770,7 @@ mapAliases {
   strelka = throw "strelka depends on Python 2.6+, and does not support Python 3."; # Added 2025-03-17
   subberthehut = throw "'subberthehut' has been removed as it was unmaintained upstream"; # Added 2025-05-17
   suidChroot = throw "'suidChroot' has been dropped as it was unmaintained, failed to build and had questionable security considerations"; # Added 2025-05-17
+  suitesparse_4_4 = throw "'suitesparse_4_4' has been removed as it was unmaintained upstream"; # Added 2025-05-17
   sumneko-lua-language-server = lua-language-server; # Added 2023-02-07
   sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
   supertag = throw "supertag has been removed as it was abandoned upstream and fails to build"; # Added 2025-04-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95f7a2e87cd1..1891c332c6f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15709,7 +15709,6 @@ with pkgs;
   sageWithDoc = sage.override { withDoc = true; };
 
   suitesparse_4_2 = callPackage ../development/libraries/science/math/suitesparse/4.2.nix { };
-  suitesparse_4_4 = callPackage ../development/libraries/science/math/suitesparse/4.4.nix { };
   suitesparse_5_3 = callPackage ../development/libraries/science/math/suitesparse {
     inherit (llvmPackages) openmp;
   };
diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
index e81f342080ad..4ffd0ffd99ff 100644
--- a/pkgs/top-level/release-alternatives.nix
+++ b/pkgs/top-level/release-alternatives.nix
@@ -19,7 +19,6 @@ let
     "octopus"
     "superlu"
     "suitesparse_5_3"
-    "suitesparse_4_4"
     "suitesparse_4_2"
     "scs"
     "scalapack"
@@ -96,7 +95,6 @@ let
     "rspamd"
     "sundials"
     "suitesparse_5_3"
-    "suitesparse_4_4"
     "suitesparse_4_2"
     "petsc"
     "cholmod-extra"
