From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] mpich.passthru.tests: add tests based on nixosTests.slurm
Date: Thu, 28 Dec 2023 14:55:11 +0000
Message-ID: <277349.patch.c787961d15aa@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/c787961d15aadddcd018e8105004b7882e6a41f8
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slurm/test.nix                   | 159 ++++++++++++-------
 pkgs/development/libraries/mpich/default.nix | 104 ++++++++----
 2 files changed, 178 insertions(+), 85 deletions(-)

diff --git a/nixos/tests/slurm/test.nix b/nixos/tests/slurm/test.nix
index 6f5a44223cde..fcf94d788d54 100644
--- a/nixos/tests/slurm/test.nix
+++ b/nixos/tests/slurm/test.nix
@@ -9,6 +9,14 @@ let
     mkIf
     types
     ;
+
+  Step = lib.types.submodule {
+    options.script = lib.mkOption { type = types.str; };
+    options.enable = lib.mkOption {
+      type = types.bool;
+      default = true;
+    };
+  };
 in
 {
   name = "slurm";
@@ -37,6 +45,10 @@ in
           internal = true;
           default = "${toString testCfg.firstNodeId}-${toString testCfg.lastNodeId}";
         };
+        steps = mkOption {
+          type = types.attrsOf Step;
+          description = "Lexicographically-ordered parts of the testScript";
+        };
       };
       config.nodes =
         let
@@ -117,6 +129,10 @@ in
                   nativeBuildInputs = [ cmake ];
                   buildInputs = [ mpi ];
 
+                  passthru = {
+                    inherit mpi;
+                  };
+
                   meta.mainProgram = "cpi";
                 }
               )
@@ -172,6 +188,8 @@ in
           };
 
           environment.systemPackages = [
+            (lib.getBin pkgs.mpi) # mpiexec
+            (pkgs.writeShellScriptBin "mpirun-cpi" "${lib.getExe' pkgs.mpi "mpirun"} ${lib.getExe nodeCfg.cpi.package}")
             nodeCfg.mpitest.package
             nodeCfg.cpi.package
           ];
@@ -190,70 +208,95 @@ in
     dbd.slurmTestNode.roles = [ "dbd" ];
   };
 
-  testScript = ''
-  from sys import stderr
-
-  start_all()
+  slurmTest.steps = {
+    "20-start-all".script = ''
+      from sys import stderr
+      start_all()
+    '';
+    "21-broken-startup".script = ''
+      # The automatic startup of munge, slurmd, slurmctld, and slurmdbd is mostly
+      # broken. E.g. slurmctld errors out if it can't reach slurmdbd immediately,
+      # etc. They appear to work in practice because they are restarted by systemd.
+      #
+      # We'll fix this in the later commits
+      with subtest("Demonstrate broken startup"):
+          try:
+            # Fails with `unit "slurmd.service" is inactive and there are no pending jobs'
+            submit.wait_for_unit("slurmd.service")
+          except Exception as e:
+            print(e, file=stderr)
+          else:
+            raise RuntimeError("slurmd.service no longer fails to start")
 
-  # The automatic startup of munge, slurmd, slurmctld, and slurmdbd is mostly
-  # broken. E.g. slurmctld errors out if it can't reach slurmdbd immediately,
-  # etc. They appear to work in practice because they are restarted by systemd.
-  #
-  # We'll fix this in the later commits
-  with subtest("Demonstrate broken startup"):
-      try:
-        # Fails with `unit "slurmd.service" is inactive and there are no pending jobs'
-        submit.wait_for_unit("slurmd.service")
-      except Exception as e:
-        print(e, file=stderr)
-      else:
-        raise RuntimeError("slurmd.service no longer fails to start")
+          submit.fail("srun -N 3 --mpi=pmix mpitest | grep size=3")
+    '';
 
-      submit.fail("srun -N 3 --mpi=pmix mpitest | grep size=3")
+    "22-systemctl-restart".script = ''
+      # Make sure DBD is up after DB initialzation
+      with subtest("can_start_slurmdbd"):
+          dbd.succeed("systemctl restart slurmdbd")
+          dbd.wait_for_unit("slurmdbd.service")
+          dbd.wait_for_open_port(6819)
 
-  # Make sure DBD is up after DB initialzation
-  with subtest("can_start_slurmdbd"):
-      dbd.succeed("systemctl restart slurmdbd")
-      dbd.wait_for_unit("slurmdbd.service")
-      dbd.wait_for_open_port(6819)
+      # there needs to be an entry for the current
+      # cluster in the database before slurmctld is restarted
+      with subtest("add_account"):
+          control.succeed("sacctmgr -i add cluster default")
+          # check for cluster entry
+          control.succeed("sacctmgr list cluster | awk '{ print $1 }' | grep default")
 
-  # there needs to be an entry for the current
-  # cluster in the database before slurmctld is restarted
-  with subtest("add_account"):
-      control.succeed("sacctmgr -i add cluster default")
-      # check for cluster entry
-      control.succeed("sacctmgr list cluster | awk '{ print $1 }' | grep default")
+      with subtest("can_start_slurmctld"):
+          control.succeed("systemctl restart slurmctld")
+          control.wait_for_unit("slurmctld.service")
 
-  with subtest("can_start_slurmctld"):
-      control.succeed("systemctl restart slurmctld")
-      control.wait_for_unit("slurmctld.service")
+      with subtest("can_start_slurmd"):
+          for node in [node1, node2, node3]:
+              node.succeed("systemctl restart slurmd.service")
+              node.wait_for_unit("slurmd")
+    '';
 
-  with subtest("can_start_slurmd"):
-      for node in [node1, node2, node3]:
-          node.succeed("systemctl restart slurmd.service")
-          node.wait_for_unit("slurmd")
+    # Test that the cluster works and can distribute jobs;
+    "23-srun-hostname".script = ''
+      with subtest("run_distributed_command"):
+          # Run `hostname` on 3 nodes of the partition (so on all the 3 nodes).
+          # The output must contain the 3 different names
+          submit.succeed("srun -N 3 hostname | sort | uniq | wc -l | xargs test 3 -eq")
 
-  # Test that the cluster works and can distribute jobs;
+          with subtest("check_slurm_dbd"):
+              # find the srun job from above in the database
+              control.succeed("sleep 5")
+              control.succeed("sacct | grep hostname")
+    '';
+    "30-srun-pmix".script = ''
+      with subtest("Test PMIx (verifies the ranks and world size, but performs no actual communication)"):
+          submit.succeed("srun -N 3 --mpi=pmix mpitest | grep size=3")
+    '';
+    # Another failure case to be fixed
+    "30-srun-pmix-cpi-asan".script = ''
+      with subtest("Demonstrate that pmix breaks with address sanitizers"):
+          submit.fail("srun -N 3 --mpi=pmix cpi-asan")
+    '';
+    "30-srun-cpi-asan".enable = lib.mkDefault false; # openmpi not built with pmi2.h
+    "30-srun-cpi-asan".script = ''
+      with subtest("Demonstrate that cpi w/o pmix succeeds satisfies asan"):
+          submit.succeed("srun -N 3 cpi-asan")
+    '';
+    # Works without asan though
+    "30-srun-cpi".script = ''
+      with subtest("Run the cpi example from mpich (test communication)"):
+          submit.succeed("srun -N 3 --mpi=pmix cpi")
+    '';
 
-  with subtest("run_distributed_command"):
-      # Run `hostname` on 3 nodes of the partition (so on all the 3 nodes).
-      # The output must contain the 3 different names
-      submit.succeed("srun -N 3 hostname | sort | uniq | wc -l | xargs test 3 -eq")
-
-      with subtest("check_slurm_dbd"):
-          # find the srun job from above in the database
-          control.succeed("sleep 5")
-          control.succeed("sacct | grep hostname")
-
-  with subtest("Test PMIx (verifies the ranks and world size, but performs no actual communication)"):
-      submit.succeed("srun -N 3 --mpi=pmix mpitest | grep size=3")
-
-  # Another failure case to be fixed
-  with subtest("Demonstrate that cpi breaks with address sanitizers"):
-      submit.fail("srun -N 3 --mpi=pmix cpi-asan")
-
-  # Works without asan though
-  with subtest("Run the cpi example from mpich (test communication)"):
-      submit.succeed("srun -N 3 --mpi=pmix cpi")
-  '';
+    # To be used with the overrides, e.g. by mpich
+    "30-mpirun-cpi".enable = lib.mkDefault false;
+    "30-mpirun-cpi".script = ''
+      with subtest("Run the cpi example from mpich (test communication)"):
+          submit.succeed("sbatch --wait -n 3 mpirun-cpi")
+    '';
+  };
+  testScript = lib.pipe config.slurmTest.steps [
+    (lib.filterAttrs (name: { enable, ... }: enable))
+    lib.attrValues
+    (lib.concatMapStringsSep "\n" ({ script, ... }: script))
+  ];
 }
diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index f53a3268b739..6193436e4943 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -1,16 +1,28 @@
-{ stdenv, lib, fetchurl, perl, gfortran
-, openssh, hwloc, python3
-# either libfabric or ucx work for ch4backend on linux. On darwin, neither of
-# these libraries currently build so this argument is ignored on Darwin.
-, ch4backend
-# Process managers to build (`--with-pm`),
-# cf. https://github.com/pmodels/mpich/blob/b80a6d7c24defe7cdf6c57c52430f8075a0a41d6/README.vin#L562-L586
-, withPm ? [ "hydra" "gforker" ]
-, pmix
-# PMIX support is likely incompatible with process managers (`--with-pm`)
-# https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
-, pmixSupport ? false
-} :
+{
+  stdenv,
+  lib,
+  fetchurl,
+  perl,
+  gfortran,
+  openssh,
+  hwloc,
+  python3,
+  # either libfabric or ucx work for ch4backend on linux. On darwin, neither of
+  # these libraries currently build so this argument is ignored on Darwin.
+  ch4backend,
+  # Process managers to build (`--with-pm`),
+  # cf. https://github.com/pmodels/mpich/blob/b80a6d7c24defe7cdf6c57c52430f8075a0a41d6/README.vin#L562-L586
+  withPm ? [
+    "hydra"
+    "gforker"
+  ],
+  pmix,
+  # PMIX support is likely incompatible with process managers (`--with-pm`)
+  # https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
+  pmixSupport ? false,
+  nixosTests,
+  mpich-pmix,
+}:
 
 let
   withPmStr = if withPm != [ ] then builtins.concatStringsSep ":" withPm else "no";
@@ -18,7 +30,7 @@ in
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
 
-stdenv.mkDerivation  rec {
+stdenv.mkDerivation rec {
   pname = "mpich";
   version = "4.1.2";
 
@@ -27,23 +39,34 @@ stdenv.mkDerivation  rec {
     sha256 = "sha256-NJLpitq2K1l+8NKS+yRZthI7yABwqKoKML5pYgdaEvA=";
   };
 
-  outputs = [ "out" "doc" "man" ];
-
-  configureFlags = [
-    "--enable-shared"
-    "--with-pm=${withPmStr}"
-  ] ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
-    "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
-    "FCFLAGS=-fallow-argument-mismatch"
-  ] ++ lib.optionals pmixSupport [
-    "--with-pmix=${lib.getDev pmix}"
+  outputs = [
+    "out"
+    "doc"
+    "man"
   ];
 
+  configureFlags =
+    [
+      "--enable-shared"
+      "--with-pm=${withPmStr}"
+    ]
+    ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
+      "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
+      "FCFLAGS=-fallow-argument-mismatch"
+    ]
+    ++ lib.optionals pmixSupport [ "--with-pmix=${lib.getDev pmix}" ];
+
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ gfortran python3 ];
-  buildInputs = [ perl openssh hwloc ]
-    ++ lib.optional (!stdenv.isDarwin) ch4backend;
+  nativeBuildInputs = [
+    gfortran
+    python3
+  ];
+  buildInputs = [
+    perl
+    openssh
+    hwloc
+  ] ++ lib.optional (!stdenv.isDarwin) ch4backend;
 
   doCheck = true;
 
@@ -54,6 +77,33 @@ stdenv.mkDerivation  rec {
     sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort
   '';
 
+  passthru.tests.slurm-mpirun = nixosTests.slurm.override {
+    extraModules = [
+      {
+        node.pkgsReadOnly = false;
+        defaults.nixpkgs.overlays = lib.mkForce [
+          (final: _: { mpi = final.mpich.override { pmixSupport = false; }; })
+        ];
+
+        slurmTest.steps."30-srun-cpi".enable = false; # no direct-srun
+        slurmTest.steps."30-srun-pmix".enable = false; # No pmix
+
+        # tests a failure, but only fails with openmpi?
+        slurmTest.steps."30-srun-pmix-cpi-asan".enable = false;
+
+        slurmTest.steps."30-mpirun-cpi".enable = true;
+      }
+    ];
+  };
+  passthru.tests.slurm-pmix = nixosTests.slurm.override {
+    extraModules = [
+      {
+        node.pkgsReadOnly = false;
+        defaults.nixpkgs.overlays = lib.mkForce [ (final: _: { mpi = final.mpich-pmix; }) ];
+      }
+    ];
+  };
+
   meta = with lib; {
     # As far as we know, --with-pmix silently disables all of `--with-pm`
     broken = pmixSupport && withPm != [ ];
