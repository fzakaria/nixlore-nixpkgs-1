From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openmpi: apply nixfmt
Date: Wed, 07 Aug 2024 11:59:55 +0000
Message-ID: <332983.patch.2149aef0540b@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983/commits/2149aef0540bc7b7c88c7de631289d8c2e7dcb2a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openmpi/default.nix | 44 ++++++++++---------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 1355b694428b..4af4c475ea62 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -112,29 +112,31 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ]
     ++ lib.optionals fortranSupport [ gfortran ];
 
-  configureFlags = [
-    (lib.enableFeature cudaSupport "mca-dso")
-    (lib.enableFeature fortranSupport "mpi-fortran")
-    (lib.withFeatureAs stdenv.isLinux "libnl" (lib.getDev libnl))
-    # Puts a "default OMPI_PRTERUN" value to mpirun / mpiexec executables
-    (lib.withFeatureAs stdenv.isLinux "prrte" (lib.getBin prrte))
-    (lib.withFeature enableSGE "sge")
-    (lib.enableFeature enablePrefix "mpirun-prefix-by-default")
-    # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
-    # https://github.com/openucx/ucx
-    # https://www.open-mpi.org/faq/?category=buildcuda
-    (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
-    (lib.enableFeature cudaSupport "dlopen")
-    (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
-    (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
-    # The flag --without-ofi-libdir is not supported from some reason, so we
-    # don't use lib.withFeatureAs
-  ] ++ lib.optional fabricSupport "--with-ofi-libdir=${lib.getLib libfabric}/lib"
+  configureFlags =
+    [
+      (lib.enableFeature cudaSupport "mca-dso")
+      (lib.enableFeature fortranSupport "mpi-fortran")
+      (lib.withFeatureAs stdenv.isLinux "libnl" (lib.getDev libnl))
+      # Puts a "default OMPI_PRTERUN" value to mpirun / mpiexec executables
+      (lib.withFeatureAs stdenv.isLinux "prrte" (lib.getBin prrte))
+      (lib.withFeature enableSGE "sge")
+      (lib.enableFeature enablePrefix "mpirun-prefix-by-default")
+      # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
+      # https://github.com/openucx/ucx
+      # https://www.open-mpi.org/faq/?category=buildcuda
+      (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
+      (lib.enableFeature cudaSupport "dlopen")
+      (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
+      (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
+      # The flag --without-ofi-libdir is not supported from some reason, so we
+      # don't use lib.withFeatureAs
+    ]
+    ++ lib.optional fabricSupport "--with-ofi-libdir=${lib.getLib libfabric}/lib"
     # The pmix flags should only be set when pmix is used
     ++ lib.optionals stdenv.isLinux [
-    "--with-pmix=${lib.getDev pmix}"
-    "--with-pmix-libdir=${lib.getLib pmix}/lib"
-  ];
+      "--with-pmix=${lib.getDev pmix}"
+      "--with-pmix-libdir=${lib.getLib pmix}/lib"
+    ];
 
   enableParallelBuilding = true;
 
