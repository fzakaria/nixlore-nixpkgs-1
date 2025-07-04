From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: extend module tests
Date: Fri, 04 Jul 2025 19:01:21 +0000
Message-ID: <422485.patch.76af9af8547c@nixpkgs.nixlore.dev>
In-Reply-To: <422485@nixpkgs.nixlore.dev>
References: <422485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422485/commits/76af9af8547cf7602a6040a08320ea0539218536
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/drupal.nix | 88 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/drupal.nix b/nixos/tests/drupal.nix
index 193061a8dc42..894cceb678d8 100644
--- a/nixos/tests/drupal.nix
+++ b/nixos/tests/drupal.nix
@@ -1,27 +1,85 @@
 { lib, ... }:
-
-{
-  name = "drupal";
-
+let
   nodes = {
-    machine_default =
-      { pkgs, ... }:
-      {
-        services.drupal = {
+
+    "drupal_nginx" = _: {
+      services.drupal.webserver = "nginx";
+      services.drupal.enable = true;
+      services.drupal.sites = {
+        "site1.local" = {
+          database.tablePrefix = "site1_";
+          enable = true;
+        };
+        "site2.local" = {
+          database.tablePrefix = "site2_";
           enable = true;
         };
       };
-  };
 
-  testScript = ''
-    machine_default.start()
-    machine_default.wait_for_unit("phpfpm-drupal-localhost.service")
-    machine_default.wait_for_unit("nginx.service")
-    machine_default.wait_for_unit("mysql.service")
-  '';
+      networking.firewall.allowedTCPPorts = [ 80 ];
+      networking.hosts."127.0.0.1" = [
+        "site1.local"
+        "site2.local"
+      ];
+    };
 
+    "drupal_caddy" = _: {
+      services.drupal.enable = true;
+      services.drupal.webserver = "caddy";
+      services.drupal.sites = {
+        "site1.local" = {
+          enable = true;
+          database.tablePrefix = "site1_";
+        };
+        "site2.local" = {
+          enable = true;
+          database.tablePrefix = "site2_";
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = [
+        80
+        443
+      ];
+      networking.hosts."127.0.0.1" = [
+        "site1.local"
+        "site2.local"
+      ];
+    };
+  };
+in
+{
+  name = "drupal";
   meta.maintainers = [
     lib.maintainers.drupol
     lib.maintainers.OulipianSummer
   ];
+
+  inherit nodes;
+
+  testScript = ''
+    start_all()
+
+    ${lib.concatStrings (
+      lib.mapAttrsToList (name: value: ''
+        ${name}.wait_for_unit("${(value null).services.drupal.webserver}")
+      '') nodes
+    )}
+
+    site_names = ["site1.local", "site2.local"]
+
+    for machine in (${lib.concatStringsSep ", " (builtins.attrNames nodes)}):
+        for site_name in site_names:
+            machine.wait_for_unit(f"phpfpm-drupal-{site_name}")
+
+            with subtest("website returns welcome screen"):
+                assert "Choose language" in machine.succeed(f"curl -k -L {site_name}")
+
+            with subtest("website is installable"):
+                assert "Database configuration" in machine.succeed(f"curl -k -L \"{site_name}/core/install.php?langcode=en&profile=standard\"")
+
+            with subtest("drupal-state-init went through"):
+                info = machine.get_unit_info(f"drupal-state-init-{site_name}")
+                assert info["Result"] == "success"
+  '';
 }
