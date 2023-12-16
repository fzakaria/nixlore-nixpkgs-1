From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.slurm: run an example from mpich
Date: Sat, 16 Dec 2023 01:20:56 +0000
Message-ID: <274578.patch.ba729fb9d9eb@nixpkgs.nixlore.dev>
In-Reply-To: <274578@nixpkgs.nixlore.dev>
References: <274578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274578/commits/ba729fb9d9ebe5ea5037e52f796f05dd34031e04
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slurm.nix | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index a6b02e970b0c..4b0a89b274c5 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -10,13 +10,43 @@ let
           AccountingStorageType=accounting_storage/slurmdbd
         '';
       };
-      environment.systemPackages = [ mpitest ];
+      environment.systemPackages = [
+        cpi
+        mpitest
+      ];
       networking.firewall.enable = false;
       systemd.tmpfiles.rules = [
         "f /etc/munge/munge.key 0400 munge munge - mungeverryweakkeybuteasytointegratoinatest"
       ];
     };
 
+    cpi = pkgs.callPackage ({ stdenv, cmake, mpich, mpi }:
+    stdenv.mkDerivation {
+      pname = "${mpich.pname}-cpi";
+      inherit (mpich) version src;
+
+      cmakeListsTxt = ''
+          cmake_minimum_required(VERSION 3.17)
+          project(cpi LANGUAGES C)
+          find_package(MPI REQUIRED)
+          add_executable(cpi ./cpi.c)
+          target_link_libraries(cpi PRIVATE MPI::MPI_C)
+          install(TARGETS cpi)
+      '';
+      passAsFile = [ "cmakeListsTxt" ];
+      postPatch = ''
+        cd examples
+        cat $cmakeListsTxtPath > CMakeLists.txt
+      '';
+
+      nativeBuildInputs = [ cmake ];
+      buildInputs = [ mpi ];
+
+      cmakeFlags = [(lib.cmakeFeature "CMAKE_C_FLAGS" "-fsanitize=address")];
+
+      meta.mainProgram = "cpi";
+    }) { };
+
     mpitest = let
       mpitestC = pkgs.writeText "mpitest.c" ''
         #include <stdio.h>
@@ -164,5 +194,8 @@ in {
 
   with subtest("run_PMIx_mpitest"):
       submit.succeed("srun -N 3 --mpi=pmix mpitest | grep size=3")
+
+  with subtest("run_PMIx_mpitest"):
+      submit.succeed("srun -N 3 --mpi=pmix cpi >&2")
   '';
 })
