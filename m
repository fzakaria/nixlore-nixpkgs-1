From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openmpi: add rocm support
Date: Sun, 15 Oct 2023 05:31:45 +0000
Message-ID: <261155.patch.8b0ccc7173d7@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155/commits/8b0ccc7173d7dbaa76c18ce05c7e1b5bdfb328c1
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openmpi/default.nix | 54 +++++++++++--------
 pkgs/top-level/all-packages.nix               | 34 ++++++++++++
 2 files changed, 66 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index d843e1e462f7..8308da241786 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -1,10 +1,13 @@
 { lib, stdenv, fetchurl, gfortran, perl, libnl
 , rdma-core, zlib, numactl, libevent, hwloc, targetPackages, symlinkJoin
-, libpsm2, libfabric, pmix, ucx
+, libpsm2, libfabric, pmix, ucx, ucc
 , config
 # Enable CUDA support
 , cudaSupport ? config.cudaSupport, cudatoolkit
 
+# Enable ROCm support
+, rocmSupport ? false, rocmPackages
+
 # Enable the Sun Grid Engine bindings
 , enableSGE ? false
 
@@ -23,6 +26,13 @@ let
     name = "${cudatoolkit.name}-unsplit";
     paths = [ cudatoolkit.out cudatoolkit.lib ];
   };
+
+  rocmList = with rocmPackages; [ rocm-core rocm-thunk rocm-runtime rocm-device-libs clr ];
+
+  rocm = symlinkJoin {
+    name = "rocm";
+    paths = rocmList;
+  };
 in stdenv.mkDerivation rec {
   pname = "openmpi";
   version = "4.1.5";
@@ -48,6 +58,8 @@ in stdenv.mkDerivation rec {
   buildInputs = [ zlib ]
     ++ lib.optionals stdenv.isLinux [ libnl numactl pmix ucx ]
     ++ lib.optionals cudaSupport [ cudatoolkit ]
+    ++ lib.optionals rocmSupport rocmList
+    ++ lib.optionals (rocmSupport || cudaSupport) [ ucc ]
     ++ [ libevent hwloc ]
     ++ lib.optional (stdenv.isLinux || stdenv.isFreeBSD) rdma-core
     ++ lib.optionals fabricSupport [ libpsm2 libfabric ];
@@ -64,12 +76,20 @@ in stdenv.mkDerivation rec {
       "--enable-mpi-cxx"
     ] ++ lib.optional enableSGE "--with-sge"
     ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
-    # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
-    # https://github.com/openucx/ucx
-    # https://www.open-mpi.org/faq/?category=buildcuda
-    ++ lib.optionals cudaSupport [ "--with-cuda=${cudatoolkit_joined}" "--enable-dlopen" ]
-    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
-    ;
+    ++ lib.optionals cudaSupport [
+      "--with-cuda=${cudatoolkit_joined}"
+      "--enable-dlopen"
+    ] ++ lib.optionals rocmSupport [
+      "--with-rocm=${rocm}"
+    ] ++ lib.optionals (cudaSupport || rocmSupport) [
+      "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib"
+      "--with-ucc=${lib.getDev ucc}" "--with-ucc-libdir=${ucc}/lib"
+    ] ++ lib.optionals fabricSupport [
+      "--with-psm2=${lib.getDev libpsm2}"
+      "--with-psm2-libdir=${libpsm2}/lib"
+      "--with-libfabric=${lib.getDev libfabric}"
+      "--with-libfabric-libdir=${libfabric}/lib"
+    ];
 
   enableParallelBuilding = true;
 
@@ -78,21 +98,11 @@ in stdenv.mkDerivation rec {
    '';
 
   postFixup = ''
-    # default compilers should be indentical to the
-    # compilers at build time
-
-    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc:' \
-      $out/share/openmpi/mpicc-wrapper-data.txt
-
-    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc:' \
-       $out/share/openmpi/ortecc-wrapper-data.txt
-
-    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++:' \
-       $out/share/openmpi/mpic++-wrapper-data.txt
-  '' + lib.optionalString fortranSupport ''
-
-    sed -i 's:compiler=.*:compiler=${gfortran}/bin/${gfortran.targetPrefix}gfortran:'  \
-       $out/share/openmpi/mpifort-wrapper-data.txt
+    # Default compilers should be identical to the compilers at build time
+    substituteInPlace $out/share/openmpi/*-wrapper-data.txt \
+      --replace "compiler=gcc" "compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc" \
+      --replace "compiler=g++" "compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++" \
+      --replace "compiler=gfortran" "compiler=${gfortran}/bin/${gfortran.targetPrefix}gfortran"
   '';
 
   doCheck = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc54104d3ddb..85ae5742b933 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12446,7 +12446,41 @@ with pkgs;
 
   openmpi = callPackage ../development/libraries/openmpi { };
 
+  openmpi-cuda = openmpi.override {
+    cudaSupport = true;
+    rocmSupport = false;
+    ucx = ucx-cuda;
+    ucc = ucc-cuda;
+  };
+
+  # We need to use the 5.0.x branch until it is released
+  openmpi-rocm = (openmpi.overrideAttrs (final: prev: {
+    version = "5.0.0rc13";
+    outputs = [ "out" ]; # no man pages?
+
+    src = fetchFromGitHub {
+      owner = "open-mpi";
+      repo = "ompi";
+      rev = "v${final.version}";
+      hash = "sha256-zjfn2+U2KylMLQ3yekbiWPwm1RaGlwBKHAln/PpStig=";
+      fetchSubmodules = true;
+    };
+
+    nativeBuildInputs = prev.nativeBuildInputs ++ [ libtool automake autoconf git flex ];
+    configureFlags = prev.configureFlags ++ [ "--disable-mpi-cxx" ];
+    postPatch = "patchShebangs .";
+    preConfigure = "./autogen.pl";
+  })).override {
+    cudaSupport = false;
+    rocmSupport = true;
+    ucx = ucx-rocm;
+    ucc = ucc-rocm;
+    pmix = pmix_5;
+  };
+
   mpi = openmpi; # this attribute should used to build MPI applications
+  mpi-cuda = openmpi-cuda; # this attribute should used to build CUDA MPI applications
+  mpi-rocm = openmpi-rocm; # this attribute should used to build ROCm MPI applications
   mpiCheckPhaseHook = callPackage ../build-support/setup-hooks/mpi-check-hook { };
 
   ucc = callPackage ../development/libraries/ucc { };
