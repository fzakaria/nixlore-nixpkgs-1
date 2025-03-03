From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nomad: Use runTest
Date: Mon, 03 Mar 2025 23:20:33 +0000
Message-ID: <386866.patch.49aef132864f@nixpkgs.nixlore.dev>
In-Reply-To: <386866@nixpkgs.nixlore.dev>
References: <386866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386866/commits/49aef132864f8613a8a7aba96cb1d7110fb713ba
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About 30% quicker to eval
Runs on macOS as a VM host
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/nomad.nix     | 164 +++++++++++++++++++-------------------
 2 files changed, 82 insertions(+), 84 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a9b33559d1c7..2763d4fec108 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -798,7 +798,7 @@ in {
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixseparatedebuginfod = handleTest ./nixseparatedebuginfod.nix {};
   node-red = handleTest ./node-red.nix {};
-  nomad = handleTest ./nomad.nix {};
+  nomad = runTest ./nomad.nix;
   non-default-filesystems = handleTest ./non-default-filesystems.nix {};
   non-switchable-system = runTest ./non-switchable-system.nix;
   noto-fonts = handleTest ./noto-fonts.nix {};
diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
index ee94b5301d0e..dd4c49feed00 100644
--- a/nixos/tests/nomad.nix
+++ b/nixos/tests/nomad.nix
@@ -1,104 +1,102 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "nomad";
-    nodes = {
-      default_server =
-        { pkgs, lib, ... }:
-        {
-          networking = {
-            interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
-              {
-                address = "192.168.1.1";
-                prefixLength = 16;
-              }
-            ];
-          };
+{ lib, ... }:
+{
+  name = "nomad";
+  nodes = {
+    default_server =
+      { pkgs, lib, ... }:
+      {
+        networking = {
+          interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
+            {
+              address = "192.168.1.1";
+              prefixLength = 16;
+            }
+          ];
+        };
 
-          environment.etc."nomad.custom.json".source = (pkgs.formats.json { }).generate "nomad.custom.json" {
-            region = "universe";
-            datacenter = "earth";
-          };
+        environment.etc."nomad.custom.json".source = (pkgs.formats.json { }).generate "nomad.custom.json" {
+          region = "universe";
+          datacenter = "earth";
+        };
 
-          services.nomad = {
-            enable = true;
+        services.nomad = {
+          enable = true;
 
-            settings = {
-              server = {
-                enabled = true;
-                bootstrap_expect = 1;
-              };
+          settings = {
+            server = {
+              enabled = true;
+              bootstrap_expect = 1;
             };
-
-            extraSettingsPaths = [ "/etc/nomad.custom.json" ];
-            enableDocker = false;
           };
-        };
 
-      custom_state_dir_server =
-        { pkgs, lib, ... }:
-        {
-          networking = {
-            interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
-              {
-                address = "192.168.1.1";
-                prefixLength = 16;
-              }
-            ];
-          };
+          extraSettingsPaths = [ "/etc/nomad.custom.json" ];
+          enableDocker = false;
+        };
+      };
+
+    custom_state_dir_server =
+      { pkgs, lib, ... }:
+      {
+        networking = {
+          interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [
+            {
+              address = "192.168.1.1";
+              prefixLength = 16;
+            }
+          ];
+        };
 
-          environment.etc."nomad.custom.json".source = (pkgs.formats.json { }).generate "nomad.custom.json" {
-            region = "universe";
-            datacenter = "earth";
-          };
+        environment.etc."nomad.custom.json".source = (pkgs.formats.json { }).generate "nomad.custom.json" {
+          region = "universe";
+          datacenter = "earth";
+        };
 
-          services.nomad = {
-            enable = true;
-            dropPrivileges = false;
+        services.nomad = {
+          enable = true;
+          dropPrivileges = false;
 
-            settings = {
-              data_dir = "/nomad/data/dir";
-              server = {
-                enabled = true;
-                bootstrap_expect = 1;
-              };
+          settings = {
+            data_dir = "/nomad/data/dir";
+            server = {
+              enabled = true;
+              bootstrap_expect = 1;
             };
-
-            extraSettingsPaths = [ "/etc/nomad.custom.json" ];
-            enableDocker = false;
           };
 
-          systemd.services.nomad.serviceConfig.ExecStartPre = "${pkgs.writeShellScript "mk_data_dir" ''
-            set -euxo pipefail
-
-            ${pkgs.coreutils}/bin/mkdir -p /nomad/data/dir
-          ''}";
+          extraSettingsPaths = [ "/etc/nomad.custom.json" ];
+          enableDocker = false;
         };
-    };
 
-    testScript = ''
-      def test_nomad_server(server):
-          server.wait_for_unit("nomad.service")
+        systemd.services.nomad.serviceConfig.ExecStartPre = "${pkgs.writeShellScript "mk_data_dir" ''
+          set -euxo pipefail
+
+          ${pkgs.coreutils}/bin/mkdir -p /nomad/data/dir
+        ''}";
+      };
+  };
+
+  testScript = ''
+    def test_nomad_server(server):
+        server.wait_for_unit("nomad.service")
 
-          # wait for healthy server
-          server.wait_until_succeeds(
-              "[ $(nomad operator raft list-peers | grep true | wc -l) == 1 ]"
-          )
+        # wait for healthy server
+        server.wait_until_succeeds(
+            "[ $(nomad operator raft list-peers | grep true | wc -l) == 1 ]"
+        )
 
-          # wait for server liveness
-          server.succeed("[ $(nomad server members | grep -o alive | wc -l) == 1 ]")
+        # wait for server liveness
+        server.succeed("[ $(nomad server members | grep -o alive | wc -l) == 1 ]")
 
-          # check the region
-          server.succeed("nomad server members | grep -o universe")
+        # check the region
+        server.succeed("nomad server members | grep -o universe")
 
-          # check the datacenter
-          server.succeed("[ $(nomad server members | grep -o earth | wc -l) == 1 ]")
+        # check the datacenter
+        server.succeed("[ $(nomad server members | grep -o earth | wc -l) == 1 ]")
 
 
-      servers = [default_server, custom_state_dir_server]
+    servers = [default_server, custom_state_dir_server]
 
-      for server in servers:
-          test_nomad_server(server)
-    '';
-  }
-)
+    for server in servers:
+        test_nomad_server(server)
+  '';
+}
