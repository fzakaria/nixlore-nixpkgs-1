From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.earlyoom: migrate to runTest and set OOMScoreAdjust
Date: Tue, 21 Jan 2025 22:05:58 +0000
Message-ID: <375649.patch.992ce68d9353@nixpkgs.nixlore.dev>
In-Reply-To: <375649@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649/commits/992ce68d9353749f154208203de579aaafc6b7cb
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/earlyoom.nix  | 71 +++++++++++++++++++--------------------
 2 files changed, 36 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd117cca93b8..bf52a27addcd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -291,7 +291,7 @@ in {
   druid = handleTestOn [ "x86_64-linux" ] ./druid {};
   drbd-driver = handleTest ./drbd-driver.nix {};
   dublin-traceroute = handleTest ./dublin-traceroute.nix {};
-  earlyoom = handleTestOn ["x86_64-linux"] ./earlyoom.nix {};
+  earlyoom = runTestOn ["x86_64-linux"] ./earlyoom.nix;
   early-mount-options = handleTest ./early-mount-options.nix {};
   ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
   ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
diff --git a/nixos/tests/earlyoom.nix b/nixos/tests/earlyoom.nix
index 259fb5aa5d44..ef5f75db46e4 100644
--- a/nixos/tests/earlyoom.nix
+++ b/nixos/tests/earlyoom.nix
@@ -1,43 +1,42 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "earlyoom";
-    meta = {
-      maintainers = with lib.maintainers; [
-        ncfavier
-        AndersonTorres
-        oxalica
-      ];
-    };
+{ lib, ... }:
+{
+  name = "earlyoom";
+  meta = {
+    maintainers = with lib.maintainers; [
+      ncfavier
+      AndersonTorres
+      oxalica
+    ];
+  };
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        # Limit VM resource usage.
-        virtualisation.memorySize = 1024;
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Limit VM resource usage.
+      virtualisation.memorySize = 1024;
 
-        services.earlyoom = {
-          enable = true;
-          # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
-          freeMemKillThreshold = 90;
-        };
+      services.earlyoom = {
+        enable = true;
+        # Use SIGKILL, or `tail` will catch SIGTERM and exit successfully.
+        freeMemKillThreshold = 90;
+      };
 
-        systemd.services.testbloat = {
-          description = "Create a lot of memory pressure";
-          serviceConfig = {
-            ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
-          };
+      systemd.services.testbloat = {
+        description = "Create a lot of memory pressure";
+        serviceConfig = {
+          OOMScoreAdjust = 1000;
+          ExecStart = "${pkgs.coreutils}/bin/tail /dev/zero";
         };
       };
+    };
 
-    testScript = ''
-      machine.wait_for_unit("earlyoom.service")
+  testScript = ''
+    machine.wait_for_unit("earlyoom.service")
 
-      with subtest("earlyoom should kill the bad service"):
-          machine.fail("systemctl start --wait testbloat.service")
-          assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
-          output = machine.succeed('journalctl -u earlyoom.service -b0')
-          assert 'low memory! at or below SIGKILL limits' in output
-    '';
-  }
-)
+    with subtest("earlyoom should kill the bad service"):
+        machine.fail("systemctl start --wait testbloat.service")
+        assert machine.get_unit_info("testbloat.service")["Result"] == "signal"
+        output = machine.succeed('journalctl -u earlyoom.service -b0')
+        assert 'low memory! at or below SIGKILL limits' in output
+  '';
+}
