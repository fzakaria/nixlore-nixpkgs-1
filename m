From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.invoiceplane: migrate to runTest
Date: Sun, 30 Mar 2025 18:29:45 +0000
Message-ID: <394694.patch.3c1d5bb96b68@nixpkgs.nixlore.dev>
In-Reply-To: <394694@nixpkgs.nixlore.dev>
References: <394694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394694/commits/3c1d5bb96b681a18371c3465c55358374d47b50f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix    |   2 +-
 nixos/tests/invoiceplane.nix | 204 +++++++++++++++++------------------
 2 files changed, 102 insertions(+), 104 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a29269a668bc..bfcf94b20fbc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -578,7 +578,7 @@ in {
   installer = handleTest ./installer.nix {};
   installer-systemd-stage-1 = handleTest ./installer-systemd-stage-1.nix {};
   intune = handleTest ./intune.nix {};
-  invoiceplane = handleTest ./invoiceplane.nix {};
+  invoiceplane = runTest ./invoiceplane.nix;
   iodine = handleTest ./iodine.nix {};
   ipv6 = handleTest ./ipv6.nix {};
   iscsi-multipath-root = handleTest ./iscsi-multipath-root.nix {};
diff --git a/nixos/tests/invoiceplane.nix b/nixos/tests/invoiceplane.nix
index b028d46cf6c7..4ead3ef94ee7 100644
--- a/nixos/tests/invoiceplane.nix
+++ b/nixos/tests/invoiceplane.nix
@@ -1,118 +1,116 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
+{ pkgs, ... }:
 
-  {
-    name = "invoiceplane";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [
-        onny
-      ];
-    };
+{
+  name = "invoiceplane";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      onny
+    ];
+  };
 
-    nodes = {
-      invoiceplane_caddy =
-        { ... }:
-        {
-          services.invoiceplane.webserver = "caddy";
-          services.invoiceplane.sites = {
-            "site1.local" = {
-              database.name = "invoiceplane1";
-              database.createLocally = true;
-              enable = true;
-            };
-            "site2.local" = {
-              database.name = "invoiceplane2";
-              database.createLocally = true;
-              enable = true;
-            };
+  nodes = {
+    invoiceplane_caddy =
+      { ... }:
+      {
+        services.invoiceplane.webserver = "caddy";
+        services.invoiceplane.sites = {
+          "site1.local" = {
+            database.name = "invoiceplane1";
+            database.createLocally = true;
+            enable = true;
+          };
+          "site2.local" = {
+            database.name = "invoiceplane2";
+            database.createLocally = true;
+            enable = true;
           };
-
-          networking.firewall.allowedTCPPorts = [ 80 ];
-          networking.hosts."127.0.0.1" = [
-            "site1.local"
-            "site2.local"
-          ];
         };
 
-      invoiceplane_nginx =
-        { ... }:
-        {
-          services.invoiceplane.webserver = "nginx";
-          services.invoiceplane.sites = {
-            "site1.local" = {
-              database.name = "invoiceplane1";
-              database.createLocally = true;
-              enable = true;
-            };
-            "site2.local" = {
-              database.name = "invoiceplane2";
-              database.createLocally = true;
-              enable = true;
-            };
-          };
+        networking.firewall.allowedTCPPorts = [ 80 ];
+        networking.hosts."127.0.0.1" = [
+          "site1.local"
+          "site2.local"
+        ];
+      };
 
-          networking.firewall.allowedTCPPorts = [ 80 ];
-          networking.hosts."127.0.0.1" = [
-            "site1.local"
-            "site2.local"
-          ];
+    invoiceplane_nginx =
+      { ... }:
+      {
+        services.invoiceplane.webserver = "nginx";
+        services.invoiceplane.sites = {
+          "site1.local" = {
+            database.name = "invoiceplane1";
+            database.createLocally = true;
+            enable = true;
+          };
+          "site2.local" = {
+            database.name = "invoiceplane2";
+            database.createLocally = true;
+            enable = true;
+          };
         };
-    };
 
-    testScript = ''
-      start_all()
+        networking.firewall.allowedTCPPorts = [ 80 ];
+        networking.hosts."127.0.0.1" = [
+          "site1.local"
+          "site2.local"
+        ];
+      };
+  };
+
+  testScript = ''
+    start_all()
 
-      invoiceplane_caddy.wait_for_unit("caddy")
-      invoiceplane_nginx.wait_for_unit("nginx")
+    invoiceplane_caddy.wait_for_unit("caddy")
+    invoiceplane_nginx.wait_for_unit("nginx")
 
-      site_names = ["site1.local", "site2.local"]
+    site_names = ["site1.local", "site2.local"]
 
-      machines = [invoiceplane_caddy, invoiceplane_nginx]
+    machines = [invoiceplane_caddy, invoiceplane_nginx]
 
-      for machine in machines:
-        machine.wait_for_open_port(80)
-        machine.wait_for_open_port(3306)
+    for machine in machines:
+      machine.wait_for_open_port(80)
+      machine.wait_for_open_port(3306)
 
-        for site_name in site_names:
-            machine.wait_for_unit(f"phpfpm-invoiceplane-{site_name}")
+      for site_name in site_names:
+          machine.wait_for_unit(f"phpfpm-invoiceplane-{site_name}")
 
-            with subtest("Website returns welcome screen"):
-                assert "Please install InvoicePlane" in machine.succeed(f"curl -L {site_name}")
+          with subtest("Website returns welcome screen"):
+              assert "Please install InvoicePlane" in machine.succeed(f"curl -L {site_name}")
 
-            with subtest("Finish InvoicePlane setup"):
-              machine.succeed(
-                f"curl -sSfL --cookie-jar cjar {site_name}/setup/language"
-              )
-              csrf_token = machine.succeed(
-                "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
-              )
-              machine.succeed(
-                f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&ip_lang=english&btn_continue=Continue' {site_name}/setup/language"
-              )
-              csrf_token = machine.succeed(
-                "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
-              )
-              machine.succeed(
-                f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/prerequisites"
-              )
-              csrf_token = machine.succeed(
-                "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
-              )
-              machine.succeed(
-                f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/configure_database"
-              )
-              csrf_token = machine.succeed(
-                "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
-              )
-              machine.succeed(
-                f"curl -sSfl --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/install_tables"
-              )
-              csrf_token = machine.succeed(
-                "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
-              )
-              machine.succeed(
-                f"curl -sSfl --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/upgrade_tables"
-              )
-    '';
-  }
-)
+          with subtest("Finish InvoicePlane setup"):
+            machine.succeed(
+              f"curl -sSfL --cookie-jar cjar {site_name}/setup/language"
+            )
+            csrf_token = machine.succeed(
+              "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
+            )
+            machine.succeed(
+              f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&ip_lang=english&btn_continue=Continue' {site_name}/setup/language"
+            )
+            csrf_token = machine.succeed(
+              "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
+            )
+            machine.succeed(
+              f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/prerequisites"
+            )
+            csrf_token = machine.succeed(
+              "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
+            )
+            machine.succeed(
+              f"curl -sSfL --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/configure_database"
+            )
+            csrf_token = machine.succeed(
+              "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
+            )
+            machine.succeed(
+              f"curl -sSfl --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/install_tables"
+            )
+            csrf_token = machine.succeed(
+              "grep ip_csrf_cookie cjar | cut -f 7 | tr -d '\n'"
+            )
+            machine.succeed(
+              f"curl -sSfl --cookie cjar --cookie-jar cjar -d '_ip_csrf={csrf_token}&btn_continue=Continue' {site_name}/setup/upgrade_tables"
+            )
+  '';
+}
