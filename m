From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixosTests.slurm: refactor using modules
Date: Thu, 28 Dec 2023 14:55:07 +0000
Message-ID: <277349.patch.5ff709324c12@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/5ff709324c12d50d4735d18967d25cde6fdcc525
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slurm/mpitest.c |  23 ++++
 nixos/tests/slurm/test.nix  | 246 +++++++++++++++++++-----------------
 2 files changed, 156 insertions(+), 113 deletions(-)
 create mode 100644 nixos/tests/slurm/mpitest.c

diff --git a/nixos/tests/slurm/mpitest.c b/nixos/tests/slurm/mpitest.c
new file mode 100644
index 000000000000..1de156d0c9e8
--- /dev/null
+++ b/nixos/tests/slurm/mpitest.c
@@ -0,0 +1,23 @@
+#include <stdio.h>
+#include <stdlib.h>
+#include <mpi.h>
+
+int
+main (int argc, char *argv[])
+{
+  int rank, size, length;
+  char name[512];
+
+  MPI_Init (&argc, &argv);
+  MPI_Comm_rank (MPI_COMM_WORLD, &rank);
+  MPI_Comm_size (MPI_COMM_WORLD, &size);
+  MPI_Get_processor_name (name, &length);
+
+  if ( rank == 0 ) printf("size=%d\n", size);
+
+  printf ("%s: hello world from process %d of %d\n", name, rank, size);
+
+  MPI_Finalize ();
+
+  return EXIT_SUCCESS;
+}
diff --git a/nixos/tests/slurm/test.nix b/nixos/tests/slurm/test.nix
index 06eebd1fb000..e9cec6067952 100644
--- a/nixos/tests/slurm/test.nix
+++ b/nixos/tests/slurm/test.nix
@@ -1,131 +1,151 @@
-({ lib, pkgs, ... }:
+{ config, lib, ... }:
 let
-    slurmconfig = {
-      services.slurm = {
-        controlMachine = "control";
-        nodeName = [ "node[1-3] CPUs=1 State=UNKNOWN" ];
-        partitionName = [ "debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP" ];
-        extraConfig = ''
-          AccountingStorageHost=dbd
-          AccountingStorageType=accounting_storage/slurmdbd
-        '';
-      };
-      environment.systemPackages = [ mpitest ];
-      networking.firewall.enable = false;
-      systemd.tmpfiles.rules = [
-        "f /etc/munge/munge.key 0400 munge munge - mungeverryweakkeybuteasytointegratoinatest"
-      ];
-    };
-
-    mpitest = let
-      mpitestC = pkgs.writeText "mpitest.c" ''
-        #include <stdio.h>
-        #include <stdlib.h>
-        #include <mpi.h>
-
-        int
-        main (int argc, char *argv[])
-        {
-          int rank, size, length;
-          char name[512];
-
-          MPI_Init (&argc, &argv);
-          MPI_Comm_rank (MPI_COMM_WORLD, &rank);
-          MPI_Comm_size (MPI_COMM_WORLD, &size);
-          MPI_Get_processor_name (name, &length);
-
-          if ( rank == 0 ) printf("size=%d\n", size);
-
-          printf ("%s: hello world from process %d of %d\n", name, rank, size);
-
-          MPI_Finalize ();
-
-          return EXIT_SUCCESS;
-        }
-      '';
-    in pkgs.runCommand "mpitest" {} ''
-      mkdir -p $out/bin
-      ${pkgs.openmpi}/bin/mpicc ${mpitestC} -o $out/bin/mpitest
-    '';
-in {
+  testCfg = config.slurmTest;
+
+  inherit (builtins) elem;
+  inherit (lib)
+    mkOption
+    mkMerge
+    mkIf
+    types
+    ;
+in
+{
   name = "slurm";
 
   meta.maintainers = [ lib.maintainers.markuskowa ];
 
-  nodes =
-    let
-    computeNode =
-      { ...}:
-      {
-        imports = [ slurmconfig ];
-        # TODO slurmd port and slurmctld port should be configurations and
-        # automatically allowed by the  firewall.
-        services.slurm = {
-          client.enable = true;
+  imports = [
+    {
+      options.slurmTest = {
+        nComputeNodes = mkOption {
+          type = types.int;
+          description = "Number of compute nodes to create for the default slurm partition";
         };
-      };
-    in {
-
-    control =
-      { ...}:
-      {
-        imports = [ slurmconfig ];
-        services.slurm = {
-          server.enable = true;
+        firstNodeId = mkOption {
+          type = types.int;
+          internal = true;
+          default = 1;
+        };
+        lastNodeId = mkOption {
+          type = types.int;
+          internal = true;
+          default = testCfg.firstNodeId + testCfg.nComputeNodes - 1;
+        };
+        nodeIdsRange = mkOption {
+          type = types.str;
+          internal = true;
+          default = "${toString testCfg.firstNodeId}-${toString testCfg.lastNodeId}";
         };
       };
+      config.nodes =
+        let
+          nodeNames = (map (n: "node${toString n}") (lib.range testCfg.firstNodeId testCfg.lastNodeId));
+        in
+        lib.genAttrs nodeNames (_: { slurmTestNode.roles = [ "compute" ]; });
+    }
+  ];
+
+  defaults =
+    { config, pkgs, ... }:
+    let
+      nodeCfg = config.slurmTestNode;
+    in
+    {
+      options.slurmTestNode = {
+        roles = mkOption {
+          type = types.listOf (
+            types.enum [
+              "slurmctld"
+              "dbd"
+              "login"
+              "compute"
+            ]
+          );
+        };
 
-    submit =
-      { ...}:
-      {
-        imports = [ slurmconfig ];
-        services.slurm = {
-          enableStools = true;
+        # NOTE: Using `callPackage` from the node's `pkgs` so that
+        # `nixpkgs.overlays` are respected in case the test is re-used in
+        # passthru tests or outside Nixpkgs
+        mpitest.package = mkOption {
+          type = types.package;
+          default =
+            pkgs.callPackage
+              (
+                { runCommand, mpi }:
+                runCommand "mpitest" { nativeBuildInputs = [ mpi ]; } ''
+                  mkdir -p $out/bin
+                  mpicc ${./mpitest.c} -o $out/bin/mpitest
+                ''
+              )
+              { };
         };
       };
+      config = mkMerge [
+        {
+          services.slurm.client.enable = elem "compute" nodeCfg.roles;
+          services.slurm.server.enable = elem "slurmctld" nodeCfg.roles;
+          services.slurm.enableStools = elem "login" nodeCfg.roles;
 
-    dbd =
-      { pkgs, ... } :
-      let
-        passFile = pkgs.writeText "dbdpassword" "password123";
-      in {
-        networking.firewall.enable = false;
-        systemd.tmpfiles.rules = [
-          "f /etc/munge/munge.key 0400 munge munge - mungeverryweakkeybuteasytointegratoinatest"
-        ];
-        services.slurm.dbdserver = {
-          enable = true;
-          storagePassFile = "${passFile}";
-        };
-        services.mysql = {
-          enable = true;
-          package = pkgs.mariadb;
-          initialScript = pkgs.writeText "mysql-init.sql" ''
-            CREATE USER 'slurm'@'localhost' IDENTIFIED BY 'password123';
-            GRANT ALL PRIVILEGES ON slurm_acct_db.* TO 'slurm'@'localhost';
-          '';
-          ensureDatabases = [ "slurm_acct_db" ];
-          ensureUsers = [{
-            ensurePermissions = { "slurm_acct_db.*" = "ALL PRIVILEGES"; };
-            name = "slurm";
-          }];
-          settings.mysqld = {
-            # recommendations from: https://slurm.schedmd.com/accounting.html#mysql-configuration
-            innodb_buffer_pool_size="1024M";
-            innodb_log_file_size="64M";
-            innodb_lock_wait_timeout=900;
+          services.slurm.dbdserver.enable = elem "dbd" nodeCfg.roles;
+          services.mysql.enable = elem "dbd" nodeCfg.roles;
+        }
+        {
+          services.slurm = {
+
+            controlMachine = "control";
+            nodeName = [ "node[${testCfg.nodeIdsRange}] CPUs=1 State=UNKNOWN" ];
+            partitionName = [
+              "debug Nodes=node[${testCfg.nodeIdsRange}] Default=YES MaxTime=INFINITE State=UP"
+            ];
+            extraConfig = ''
+              AccountingStorageHost=dbd
+              AccountingStorageType=accounting_storage/slurmdbd
+            '';
+
+            dbdserver.storagePassFile = "${pkgs.writeText "dbdpassword" "password123"}";
           };
-        };
-      };
 
-    node1 = computeNode;
-    node2 = computeNode;
-    node3 = computeNode;
-  };
+          services.mysql = {
+            package = pkgs.mariadb;
+            initialScript = pkgs.writeText "mysql-init.sql" ''
+              CREATE USER 'slurm'@'localhost' IDENTIFIED BY 'password123';
+              GRANT ALL PRIVILEGES ON slurm_acct_db.* TO 'slurm'@'localhost';
+            '';
+            ensureDatabases = [ "slurm_acct_db" ];
+            ensureUsers = [
+              {
+                ensurePermissions = {
+                  "slurm_acct_db.*" = "ALL PRIVILEGES";
+                };
+                name = "slurm";
+              }
+            ];
+            settings.mysqld = {
+              # recommendations from: https://slurm.schedmd.com/accounting.html#mysql-configuration
+              innodb_buffer_pool_size = "1024M";
+              innodb_log_file_size = "64M";
+              innodb_lock_wait_timeout = 900;
+            };
+          };
 
+          environment.systemPackages = [ nodeCfg.mpitest.package ];
+          networking.firewall.enable = false;
+          systemd.tmpfiles.rules = [
+            "f /etc/munge/munge.key 0400 munge munge - mungeverryweakkeybuteasytointegratoinatest"
+          ];
+        }
+      ];
+    };
+
+  slurmTest.nComputeNodes = 3;
+  nodes = {
+    control.slurmTestNode.roles = [ "slurmctld" ];
+    submit.slurmTestNode.roles = [ "login" ];
+    dbd.slurmTestNode.roles = [ "dbd" ];
+  };
 
-  testScript =
-  ''
+  testScript = ''
   start_all()
 
   # Make sure DBD is up after DB initialzation
@@ -165,4 +185,4 @@ in {
   with subtest("run_PMIx_mpitest"):
       submit.succeed("srun -N 3 --mpi=pmix mpitest | grep size=3")
   '';
-})
+}
