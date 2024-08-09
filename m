From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpiCheckPhaseHook: update to use openmpi-5 compatible parameters
Date: Fri, 09 Aug 2024 12:53:14 +0000
Message-ID: <333444.patch.b898495c9a00@nixpkgs.nixlore.dev>
In-Reply-To: <333444@nixpkgs.nixlore.dev>
References: <333444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333444/commits/b898495c9a00b3cd9966440dcf8d5db388529b92
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/mpi-check-hook/mpi-check-hook.sh         | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh b/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh
index fca1f7b7f932..41b6d864c8a5 100644
--- a/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh
+++ b/pkgs/build-support/setup-hooks/mpi-check-hook/mpi-check-hook.sh
@@ -33,10 +33,17 @@ setupMpiCheck() {
 
   case $mpiType in
     openmpi)
-      # make sure the test starts even if we have less than the requested amount of cores
+      # Note, that openmpi-5 switched to using PRRTE.
+      # Thus we need to set PRTE_MCA_* instead of OMPI_MCA_*.
+      # We keep the openmpi-4 parameters for backward compatability.
+
+      # Make sure the test starts even if we have less than the requested amount of cores
       export OMPI_MCA_rmaps_base_oversubscribe=1
+      export PRTE_MCA_rmaps_default_mapping_policy=node:oversubscribe
+
       # Disable CPU pinning
       export OMPI_MCA_hwloc_base_binding_policy=none
+      export PRTE_MCA_hwloc_default_binding_policy=none
       ;;
     MPICH)
       # Fix to make mpich run in a sandbox
