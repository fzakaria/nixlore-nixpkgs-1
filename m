From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] nixosTests.earlyoom: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:14 +0000
Message-ID: <414711.patch.7ea4b7c71aec@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/7ea4b7c71aec46d92350bf7a58c3e7056e37a2ae
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/earlyoom.nix  | 66 ++++++++++++++++++---------------------
 2 files changed, 32 insertions(+), 36 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9852b5f5b8b9..afcd460418d4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -434,7 +434,7 @@ in
   drbd-driver = runTest ./drbd-driver.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
-  earlyoom = handleTestOn [ "x86_64-linux" ] ./earlyoom.nix { };
+  earlyoom = runTestOn [ "x86_64-linux" ] ./earlyoom.nix;
   early-mount-options = handleTest ./early-mount-options.nix { };
   ec2-config = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-config or { };
   ec2-nixops = (handleTestOn [ "x86_64-linux" ] ./ec2.nix { }).boot-ec2-nixops or { };
diff --git a/nixos/tests/earlyoom.nix b/nixos/tests/earlyoom.nix
index 874634bb2229..35415bed87a3 100644
--- a/nixos/tests/earlyoom.nix
+++ b/nixos/tests/earlyoom.nix
@@ -1,42 +1,38 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "earlyoom";
-    meta = {
-      maintainers = with lib.maintainers; [
-        ncfavier
-        oxalica
-      ];
-    };
+{ lib, ... }:
+{
+  name = "earlyoom";
+  meta.maintainers = with lib.maintainers; [
+    ncfavier
+    oxalica
+  ];
 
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
