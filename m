From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.netbox-branching: init
Date: Sat, 15 Feb 2025 13:25:03 +0000
Message-ID: <382309.patch.df4c03c046de@nixpkgs.nixlore.dev>
In-Reply-To: <382309@nixpkgs.nixlore.dev>
References: <382309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382309/commits/df4c03c046de9b881504e6ee8b200f63f15e73cd
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/netbox-branching.nix | 65 ++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/tests/netbox-branching.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..3e37cae9c85a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1236,6 +1236,7 @@ in
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
   netbox = runTest ./web-apps/netbox/default.nix;
+  netbox-branching = runTest ./netbox-branching.nix;
   netdata = runTest ./netdata.nix;
   netfoil = runTest ./netfoil.nix;
   netplan = runTest ./netplan.nix;
diff --git a/nixos/tests/netbox-branching.nix b/nixos/tests/netbox-branching.nix
new file mode 100644
index 000000000000..85b231bbbe2b
--- /dev/null
+++ b/nixos/tests/netbox-branching.nix
@@ -0,0 +1,65 @@
+{ pkgs, lib, ... }:
+{
+  name = "netbox-branching";
+
+  nodes = {
+    machine = {
+      environment.etc."netbox/secret.key".text = ''
+        secretsecretsecretsecretsecretsecretsecretsecret00
+      '';
+
+      services = {
+        postgresql = {
+          enable = true;
+          ensureDatabases = [ "netbox" ];
+          ensureUsers = [
+            {
+              name = "netbox";
+              ensureDBOwnership = true;
+            }
+          ];
+        };
+
+        netbox = {
+          enable = true;
+          secretKeyFile = "/etc/netbox/secret.key";
+          apiTokenPeppersFile = "/etc/netbox/secret.key";
+          plugins = ps: [
+            ps.netbox-branching
+          ];
+          settings = {
+            PLUGINS = [
+              # Note that netbox_branching MUST be the last plugin listed
+              # (see https://github.com/netboxlabs/netbox-branching/blob/main/README.md)
+              "netbox_branching"
+            ];
+          };
+          extraConfig = ''
+            from netbox_branching.utilities import DynamicSchemaDict
+
+            DATABASES = DynamicSchemaDict(DATABASE)
+            del DATABASE
+
+            DATABASE_ROUTERS = [
+              'netbox_branching.database.BranchAwareRouter',
+            ]
+          '';
+        };
+      };
+
+      # initial django database migrations exceeds default timeout
+      systemd.services.netbox.serviceConfig.TimeoutStartSec = "10min";
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("netbox.service")
+    machine.wait_for_open_port(8001)
+
+    # check if the plugin is installed
+    machine.succeed("${lib.getExe pkgs.netbox} shell -c 'from django.conf import settings; print(settings.PLUGINS)' | grep netbox_branching")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ felbinger ];
+}
