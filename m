From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/loki: Moved existing test to subdirectory
Date: Mon, 20 May 2024 17:32:53 +0000
Message-ID: <313189.patch.7ac7047d7140@nixpkgs.nixlore.dev>
In-Reply-To: <313189@nixpkgs.nixlore.dev>
References: <313189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313189/commits/7ac7047d7140a3f7b7f87cac5321d64390d9fd08
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  2 +-
 nixos/tests/loki.nix            | 64 ---------------------------------
 nixos/tests/loki/default.nix    |  5 +++
 nixos/tests/loki/standalone.nix | 64 +++++++++++++++++++++++++++++++++
 4 files changed, 70 insertions(+), 65 deletions(-)
 delete mode 100644 nixos/tests/loki.nix
 create mode 100644 nixos/tests/loki/default.nix
 create mode 100644 nixos/tests/loki/standalone.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 948c86833ae6..2214ac7fcf35 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -853,7 +853,7 @@ in
   locate = runTest ./locate.nix;
   login = runTest ./login.nix;
   logrotate = runTest ./logrotate.nix;
-  loki = runTest ./loki.nix;
+  loki = import ./loki { inherit runTest; };
   luks = runTest ./luks.nix;
   lvm2 = handleTest ./lvm2 { };
   lxc = handleTest ./lxc { };
diff --git a/nixos/tests/loki.nix b/nixos/tests/loki.nix
deleted file mode 100644
index 1c67b0e7f7f2..000000000000
--- a/nixos/tests/loki.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, pkgs, ... }:
-
-{
-  name = "loki";
-
-  meta.maintainers = [ ];
-
-  nodes.machine =
-    { ... }:
-    {
-      services.loki = {
-        enable = true;
-
-        # FIXME: revert to original file when upstream fix released
-        #  https://github.com/grafana/loki/issues/16990
-        #  https://github.com/grafana/loki/issues/17736
-        # configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
-        configFile = pkgs.runCommand "patched-loki-cfg.yml" { } ''
-          substitute "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" "$out" \
-            --replace-fail "enable_multi_variant_queries: true" ""
-        '';
-      };
-      services.promtail = {
-        enable = true;
-        configuration = {
-          server = {
-            http_listen_port = 9080;
-            grpc_listen_port = 0;
-          };
-          clients = [ { url = "http://localhost:3100/loki/api/v1/push"; } ];
-          scrape_configs = [
-            {
-              job_name = "system";
-              static_configs = [
-                {
-                  targets = [ "localhost" ];
-                  labels = {
-                    job = "varlogs";
-                    __path__ = "/var/log/*log";
-                  };
-                }
-              ];
-            }
-          ];
-        };
-      };
-    };
-
-  testScript = ''
-    machine.start
-    machine.wait_for_unit("loki.service")
-    machine.wait_for_unit("promtail.service")
-    machine.wait_for_open_port(3100)
-    machine.wait_for_open_port(9080)
-    machine.succeed("echo 'Loki Ingestion Test' > /var/log/testlog")
-    # should not have access to journal unless specified
-    machine.fail(
-        "systemctl show --property=SupplementaryGroups promtail | grep -q systemd-journal"
-    )
-    machine.wait_until_succeeds(
-        "${pkgs.grafana-loki}/bin/logcli --addr='http://localhost:3100' query --no-labels '{job=\"varlogs\",filename=\"/var/log/testlog\"}' | grep -q 'Loki Ingestion Test'"
-    )
-  '';
-}
diff --git a/nixos/tests/loki/default.nix b/nixos/tests/loki/default.nix
new file mode 100644
index 000000000000..2b55506f8a2e
--- /dev/null
+++ b/nixos/tests/loki/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+
+{
+  standalone = runTest ./standalone.nix;
+}
diff --git a/nixos/tests/loki/standalone.nix b/nixos/tests/loki/standalone.nix
new file mode 100644
index 000000000000..1c67b0e7f7f2
--- /dev/null
+++ b/nixos/tests/loki/standalone.nix
@@ -0,0 +1,64 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "loki";
+
+  meta.maintainers = [ ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.loki = {
+        enable = true;
+
+        # FIXME: revert to original file when upstream fix released
+        #  https://github.com/grafana/loki/issues/16990
+        #  https://github.com/grafana/loki/issues/17736
+        # configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
+        configFile = pkgs.runCommand "patched-loki-cfg.yml" { } ''
+          substitute "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" "$out" \
+            --replace-fail "enable_multi_variant_queries: true" ""
+        '';
+      };
+      services.promtail = {
+        enable = true;
+        configuration = {
+          server = {
+            http_listen_port = 9080;
+            grpc_listen_port = 0;
+          };
+          clients = [ { url = "http://localhost:3100/loki/api/v1/push"; } ];
+          scrape_configs = [
+            {
+              job_name = "system";
+              static_configs = [
+                {
+                  targets = [ "localhost" ];
+                  labels = {
+                    job = "varlogs";
+                    __path__ = "/var/log/*log";
+                  };
+                }
+              ];
+            }
+          ];
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start
+    machine.wait_for_unit("loki.service")
+    machine.wait_for_unit("promtail.service")
+    machine.wait_for_open_port(3100)
+    machine.wait_for_open_port(9080)
+    machine.succeed("echo 'Loki Ingestion Test' > /var/log/testlog")
+    # should not have access to journal unless specified
+    machine.fail(
+        "systemctl show --property=SupplementaryGroups promtail | grep -q systemd-journal"
+    )
+    machine.wait_until_succeeds(
+        "${pkgs.grafana-loki}/bin/logcli --addr='http://localhost:3100' query --no-labels '{job=\"varlogs\",filename=\"/var/log/testlog\"}' | grep -q 'Loki Ingestion Test'"
+    )
+  '';
+}
