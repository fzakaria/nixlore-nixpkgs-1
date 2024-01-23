From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] openmpi: build with slurm's libpmi2 support
Date: Tue, 23 Jan 2024 03:09:25 +0000
Message-ID: <283071.patch.5d6dc3da8857@nixpkgs.nixlore.dev>
In-Reply-To: <283071@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071/commits/5d6dc3da885703afc8e7397aa260b2332ba0dae8
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4e512f51da9f668870d994fa9c2200b8c135454)
---
 .../development/libraries/openmpi/default.nix | 48 ++++++++++++++-----
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index a8bd8acacd59..1d0136b741f1 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -16,6 +16,10 @@
 
 # Enable Fortran support
 , fortranSupport ? true
+
+, withPmi ? "slurm"
+
+, slurm
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +45,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "man" ];
 
   buildInputs = [ zlib ]
+    ++ lib.optionals (withPmi == "slurm") [ (lib.getLib slurm) ]
     ++ lib.optionals stdenv.isLinux [ libnl numactl pmix ucx ucc ]
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
     ++ [ libevent hwloc ]
@@ -51,21 +56,35 @@ stdenv.mkDerivation rec {
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ]
     ++ lib.optionals fortranSupport [ gfortran ];
 
-  configureFlags = lib.optional (!cudaSupport) "--disable-mca-dso"
-    ++ lib.optional (!fortranSupport) "--disable-mpi-fortran"
-    ++ lib.optionals stdenv.isLinux  [
+  configureFlags =
+    [
+      # UCX support is recommended to use with cuda for the most robust OpenMPI build
+      # https://github.com/openucx/ucx
+      # https://www.open-mpi.org/faq/?category=buildcuda
+      (lib.withFeature true "ucc")
+      (lib.withFeature true "ucx")
+
+      (lib.enableFeature (!cudaSupport) "mca-dso")
+      (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
+      (lib.withFeatureAs cudaSupport "cuda-libdir" (lib.getLib cudaPackages.cuda_cudart))
+      (lib.enableFeature cudaSupport "dlopen")
+      (lib.enableFeature cudaSupport "mca-dso") # Consider specifying the list of "components"
+
+      (lib.withFeatureAs stdenv.isLinux "pmix" (lib.getDev pmix))
+      (lib.withFeatureAs stdenv.isLinux "pmix-libdir" "${lib.getLib pmix}/lib")
+    ]
+    ++ lib.optionals (!fortranSupport) [ "--disable-mpi-fortran" ]
+    ++ lib.optionals stdenv.isLinux [
       "--with-libnl=${lib.getDev libnl}"
-      "--with-pmix=${lib.getDev pmix}"
-      "--with-pmix-libdir=${pmix}/lib"
       "--enable-mpi-cxx"
-    ] ++ lib.optional enableSGE "--with-sge"
-    ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
-    # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
-    # https://github.com/openucx/ucx
-    # https://www.open-mpi.org/faq/?category=buildcuda
-    ++ lib.optionals cudaSupport [ "--with-cuda=${cudaPackages.cuda_cudart}" "--enable-dlopen" ]
-    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
-    ;
+    ]
+    ++ lib.optionals enableSGE [ "--with-sge" ]
+    ++ lib.optionals (withPmi == "slurm") [ "--with-pmi=${lib.getDev slurm}" ]
+    ++ lib.optionals enablePrefix [ "--enable-mpirun-prefix-by-default" ]
+    ++ lib.optionals fabricSupport [
+      "--with-psm2=${lib.getDev libpsm2}"
+      "--with-libfabric=${lib.getDev libfabric}"
+    ];
 
   enableParallelBuilding = true;
 
@@ -99,6 +118,9 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    broken = let noneOf = builtins.all (x: !x) ; in noneOf [
+      (builtins.elem withPmi [ "slurm" ])
+    ];
     homepage = "https://www.open-mpi.org/";
     description = "Open source MPI-3 implementation";
     longDescription = "The Open MPI Project is an open source MPI-3 implementation that is developed and maintained by a consortium of academic, research, and industry partners. Open MPI is therefore able to combine the expertise, technologies, and resources from all across the High Performance Computing community in order to build the best MPI library available. Open MPI offers advantages for system and software vendors, application developers and computer science researchers.";
