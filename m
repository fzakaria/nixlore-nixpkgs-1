From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.telegraf: switch to runTest
Date: Wed, 12 Mar 2025 02:24:50 +0000
Message-ID: <389141.patch.adb5aac35f8f@nixpkgs.nixlore.dev>
In-Reply-To: <389141@nixpkgs.nixlore.dev>
References: <389141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389141/commits/adb5aac35f8fb16a1e43605ace15959cebd72700
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/telegraf.nix  | 82 +++++++++++++++++++--------------------
 2 files changed, 41 insertions(+), 43 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bec1dc19d8e6..e54ee04ed561 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1163,7 +1163,7 @@ in {
   tayga = handleTest ./tayga.nix {};
   technitium-dns-server = handleTest ./technitium-dns-server.nix {};
   teeworlds = handleTest ./teeworlds.nix {};
-  telegraf = handleTest ./telegraf.nix {};
+  telegraf = runTest ./telegraf.nix;
   teleport = handleTest ./teleport.nix {};
   teleports = runTest ./teleports.nix;
   thelounge = handleTest ./thelounge.nix {};
diff --git a/nixos/tests/telegraf.nix b/nixos/tests/telegraf.nix
index 93d4c85b3e8d..e09b1848882f 100644
--- a/nixos/tests/telegraf.nix
+++ b/nixos/tests/telegraf.nix
@@ -1,47 +1,45 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "telegraf";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ mic92 ];
-    };
+{ pkgs, ... }:
+{
+  name = "telegraf";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ mic92 ];
+  };
 
-    nodes.machine =
-      { ... }:
-      {
-        services.telegraf.enable = true;
-        services.telegraf.environmentFiles = [
-          (pkgs.writeText "secrets" ''
-            SECRET=example
-          '')
-        ];
-        services.telegraf.extraConfig = {
-          agent.interval = "1s";
-          agent.flush_interval = "1s";
-          inputs.exec = {
-            commands = [
-              "${pkgs.runtimeShell} -c 'echo $SECRET,tag=a i=42i'"
-            ];
-            timeout = "5s";
-            data_format = "influx";
-          };
-          inputs.ping = {
-            urls = [ "127.0.0.1" ];
-            count = 4;
-            interval = "10s";
-            timeout = 1.0;
-          };
-          outputs.file.files = [ "/tmp/metrics.out" ];
-          outputs.file.data_format = "influx";
+  nodes.machine =
+    { ... }:
+    {
+      services.telegraf.enable = true;
+      services.telegraf.environmentFiles = [
+        (pkgs.writeText "secrets" ''
+          SECRET=example
+        '')
+      ];
+      services.telegraf.extraConfig = {
+        agent.interval = "1s";
+        agent.flush_interval = "1s";
+        inputs.exec = {
+          commands = [
+            "${pkgs.runtimeShell} -c 'echo $SECRET,tag=a i=42i'"
+          ];
+          timeout = "5s";
+          data_format = "influx";
+        };
+        inputs.ping = {
+          urls = [ "127.0.0.1" ];
+          count = 4;
+          interval = "10s";
+          timeout = 1.0;
         };
+        outputs.file.files = [ "/tmp/metrics.out" ];
+        outputs.file.data_format = "influx";
       };
+    };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("telegraf.service")
-      machine.wait_until_succeeds("grep -q example /tmp/metrics.out")
-      machine.wait_until_succeeds("grep -q ping /tmp/metrics.out")
-    '';
-  }
-)
+    machine.wait_for_unit("telegraf.service")
+    machine.wait_until_succeeds("grep -q example /tmp/metrics.out")
+    machine.wait_until_succeeds("grep -q ping /tmp/metrics.out")
+  '';
+}
