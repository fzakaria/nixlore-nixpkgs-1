From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpiCheckPhaseHook: use low-level env HWLOC_XMLFILE in all MPI implementations
Date: Wed, 16 Apr 2025 13:19:33 +0000
Message-ID: <399205.patch.fd12b140a4ab@nixpkgs.nixlore.dev>
In-Reply-To: <399205@nixpkgs.nixlore.dev>
References: <399205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399205/commits/fd12b140a4ab66ec7e2f057701efff3db4e09e57
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HWLOC_XMLFILE is lower-level than PRTE_MCA_hwloc_use_topo_file.
Setting PRTE_MCA_hwloc_use_topo_file require processes managed by prterun/mpiexec.
While setting HWLOC_XMLFILE will always work in sandbox environment.
This commit fix the annoying error message
    "[hwloc/linux] failed to find sysfs cpu topology directory, aborting linux discovery."
When running mpi4py related python tests not managed by mpiexec.
---
 pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
index 77d7290e2ec1..be2203951c0f 100644
--- a/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
+++ b/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh
@@ -55,7 +55,7 @@ setupMpiCheck() {
       # The solution is to use a preset cpu topology file and disable ucx model.
 
       # Disable sysfs cpu topology directory discovery.
-      export PRTE_MCA_hwloc_use_topo_file="@topology@"
+      export HWLOC_XMLFILE="@topology@"
       # Use the network model ob1 instead of ucx.
       export OMPI_MCA_pml=ob1
       ;;
@@ -68,6 +68,8 @@ setupMpiCheck() {
     MVAPICH)
       # Disable CPU pinning
       export MV2_ENABLE_AFFINITY=0
+      # Disable sysfs cpu topology directory discovery.
+      export HWLOC_XMLFILE="@topology@"
       ;;
   esac
 
