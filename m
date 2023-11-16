From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixosTests.slurm: demonstrate slurmctld starting before slurmdbd
Date: Thu, 16 Nov 2023 18:28:17 +0000
Message-ID: <267936.patch.a11a4c66ac8a@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/a11a4c66ac8a83cab195a3579200ed84f01423aa
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also test `srun` before `systemctl restart`.
---
 nixos/tests/slurm.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index a6b02e970b0c..ce4ce5c3e3f1 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -126,8 +126,14 @@ in {
 
   testScript =
   ''
+  control.wait_for_unit("slurmctld.service")
+  submit.wait_for_unit("network-online.target")
+
   start_all()
 
+  with subtest("run_PMIx_mpitest"):
+      submit.succeed("srun --wait=0 -N 3 --mpi=pmix mpitest | grep size=3")
+
   # Make sure DBD is up after DB initialzation
   with subtest("can_start_slurmdbd"):
       dbd.succeed("systemctl restart slurmdbd")
@@ -136,9 +142,7 @@ in {
 
   # there needs to be an entry for the current
   # cluster in the database before slurmctld is restarted
-  with subtest("add_account"):
-      control.succeed("sacctmgr -i add cluster default")
-      # check for cluster entry
+  with subtest("default_account_exists"):
       control.succeed("sacctmgr list cluster | awk '{ print $1 }' | grep default")
 
   with subtest("can_start_slurmctld"):
