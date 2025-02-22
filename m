From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test/evcc: migrate to runTest
Date: Sat, 22 Feb 2025 01:22:15 +0000
Message-ID: <384098.patch.dbdee4ab67ce@nixpkgs.nixlore.dev>
In-Reply-To: <384098@nixpkgs.nixlore.dev>
References: <384098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384098/commits/dbdee4ab67ce7ffb393f61bc50a330cc7e3fb5ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/evcc.nix      | 182 +++++++++++++++++++-------------------
 2 files changed, 90 insertions(+), 94 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index de8d97bd2e5f..5cc5a3e5d56d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -329,7 +329,7 @@ in {
   etcd-cluster = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix {};
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
-  evcc = handleTest ./evcc.nix {};
+  evcc = runTest ./evcc.nix;
   fail2ban = handleTest ./fail2ban.nix { };
   fakeroute = handleTest ./fakeroute.nix {};
   fancontrol = handleTest ./fancontrol.nix {};
diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
index 1988ed3f1a9b..465dca58bc30 100644
--- a/nixos/tests/evcc.nix
+++ b/nixos/tests/evcc.nix
@@ -1,107 +1,103 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
+{ pkgs, lib, ... }:
 
-  {
-    name = "evcc";
-    meta.maintainers = with lib.maintainers; [ hexa ];
+{
+  name = "evcc";
+  meta.maintainers = with lib.maintainers; [ hexa ];
 
-    nodes = {
-      machine =
-        { config, ... }:
-        {
-          services.evcc = {
-            enable = true;
-            settings = {
-              network = {
-                schema = "http";
-                host = "localhost";
-                port = 7070;
-              };
+  nodes = {
+    machine = {
+      services.evcc = {
+        enable = true;
+        settings = {
+          network = {
+            schema = "http";
+            host = "localhost";
+            port = 7070;
+          };
 
-              log = "info";
+          log = "info";
 
-              site = {
-                title = "NixOS Test";
-                meters = {
-                  grid = "grid";
-                  pv = "pv";
-                };
-              };
+          site = {
+            title = "NixOS Test";
+            meters = {
+              grid = "grid";
+              pv = "pv";
+            };
+          };
 
-              meters = [
-                {
-                  type = "custom";
-                  name = "grid";
-                  power = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo -4500'";
-                  };
-                }
-                {
-                  type = "custom";
-                  name = "pv";
-                  power = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo 7500'";
-                  };
-                }
-              ];
+          meters = [
+            {
+              type = "custom";
+              name = "grid";
+              power = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo -4500'";
+              };
+            }
+            {
+              type = "custom";
+              name = "pv";
+              power = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo 7500'";
+              };
+            }
+          ];
 
-              chargers = [
-                {
-                  name = "dummy-charger";
-                  type = "custom";
-                  status = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo charger status A'";
-                  };
-                  enabled = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo charger enabled state false'";
-                  };
-                  enable = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo set charger enabled state true'";
-                  };
-                  maxcurrent = {
-                    source = "script";
-                    cmd = "/bin/sh -c 'echo set charger max current 7200'";
-                  };
-                }
-              ];
+          chargers = [
+            {
+              name = "dummy-charger";
+              type = "custom";
+              status = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo charger status A'";
+              };
+              enabled = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo charger enabled state false'";
+              };
+              enable = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo set charger enabled state true'";
+              };
+              maxcurrent = {
+                source = "script";
+                cmd = "/bin/sh -c 'echo set charger max current 7200'";
+              };
+            }
+          ];
 
-              loadpoints = [
-                {
-                  title = "Dummy";
-                  charger = "dummy-charger";
-                }
-              ];
-            };
-          };
+          loadpoints = [
+            {
+              title = "Dummy";
+              charger = "dummy-charger";
+            }
+          ];
         };
+      };
     };
+  };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      machine.wait_for_unit("evcc.service")
-      machine.wait_for_open_port(7070)
+    machine.wait_for_unit("evcc.service")
+    machine.wait_for_open_port(7070)
 
-      with subtest("Check package version propagates into frontend"):
-          machine.fail(
-              "curl --fail http://localhost:7070 | grep '0.0.1-alpha'"
-          )
-          machine.succeed(
-              "curl --fail http://localhost:7070 | grep '${pkgs.evcc.version}'"
-          )
+    with subtest("Check package version propagates into frontend"):
+        machine.fail(
+            "curl --fail http://localhost:7070 | grep '0.0.1-alpha'"
+        )
+        machine.succeed(
+            "curl --fail http://localhost:7070 | grep '${pkgs.evcc.version}'"
+        )
 
-      with subtest("Check journal for errors"):
-          _, output = machine.execute("journalctl -o cat -u evcc.service")
-          assert "FATAL" not in output
+    with subtest("Check journal for errors"):
+        _, output = machine.execute("journalctl -o cat -u evcc.service")
+        assert "FATAL" not in output
 
-      with subtest("Check systemd hardening"):
-          _, output = machine.execute("systemd-analyze security evcc.service | grep -v '✓'")
-          machine.log(output)
-    '';
-  }
-)
+    with subtest("Check systemd hardening"):
+        _, output = machine.execute("systemd-analyze security evcc.service | grep -v '✓'")
+        machine.log(output)
+  '';
+}
