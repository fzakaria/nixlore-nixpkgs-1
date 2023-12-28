From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] openmpi: force --with-uc{c,x}
Date: Thu, 28 Dec 2023 14:55:14 +0000
Message-ID: <277349.patch.559608567aea@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/559608567aea79d450be226e7057491f9725d303
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...which were previously ignored; these already support CUDA since a while ago
---
 pkgs/development/libraries/openmpi/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 471494a33d23..01ab1bbc4c1b 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -56,7 +56,13 @@ stdenv.mkDerivation rec {
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ]
     ++ lib.optionals fortranSupport [ gfortran ];
 
-  configureFlags = lib.optional (!cudaSupport) "--disable-mca-dso"
+  configureFlags =
+    [
+      "--with-ucc=${lib.getDev ucc}"
+      "--with-ucx=${lib.getDev ucx}"
+      "--with-ucx-libdir=${lib.getLib ucx}/lib"
+    ]
+    ++ lib.optional (!cudaSupport) "--disable-mca-dso"
     ++ lib.optional (!fortranSupport) "--disable-mpi-fortran"
     ++ lib.optionals stdenv.isLinux  [
       "--with-libnl=${lib.getDev libnl}"
@@ -69,7 +75,10 @@ stdenv.mkDerivation rec {
     # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
     # https://github.com/openucx/ucx
     # https://www.open-mpi.org/faq/?category=buildcuda
-    ++ lib.optionals cudaSupport [ "--with-cuda=${cudaPackages.cuda_cudart}" "--enable-dlopen" ]
+    ++ lib.optionals cudaSupport [
+      "--with-cuda=${cudaPackages.cuda_cudart}"
+      "--enable-dlopen"
+    ]
     ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
     ;
 
