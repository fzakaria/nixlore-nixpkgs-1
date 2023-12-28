From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] openmpi: build with slurm's libpmi2 support
Date: Thu, 28 Dec 2023 14:55:13 +0000
Message-ID: <277349.patch.c4e512f51da9@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/c4e512f51da9f668870d994fa9c2200b8c135454
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index a8bd8acacd59..471494a33d23 100644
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
@@ -59,6 +64,7 @@ stdenv.mkDerivation rec {
       "--with-pmix-libdir=${pmix}/lib"
       "--enable-mpi-cxx"
     ] ++ lib.optional enableSGE "--with-sge"
+    ++ lib.optionals (withPmi == "slurm") [ "--with-pmi=${lib.getDev slurm}" ]
     ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
     # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
     # https://github.com/openucx/ucx
@@ -99,6 +105,9 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    broken = let noneOf = builtins.all (x: !x) ; in noneOf [
+      (builtins.elem withPmi [ "slurm" ])
+    ];
     homepage = "https://www.open-mpi.org/";
     description = "Open source MPI-3 implementation";
     longDescription = "The Open MPI Project is an open source MPI-3 implementation that is developed and maintained by a consortium of academic, research, and industry partners. Open MPI is therefore able to combine the expertise, technologies, and resources from all across the High Performance Computing community in order to build the best MPI library available. Open MPI offers advantages for system and software vendors, application developers and computer science researchers.";
