From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.caddy: Add test for multiple hostnames
Date: Tue, 07 Jan 2025 13:23:52 +0000
Message-ID: <371802.patch.dacfe3f0295e@nixpkgs.nixlore.dev>
In-Reply-To: <371802@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802/commits/dacfe3f0295e4e827048cd08424da628c9ff4802
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/caddy.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index a5ca2f3d29bf..71d73465d088 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -41,6 +41,11 @@ import ./make-test-python.nix (
               "http://localhost:8081" = { };
             };
           };
+          specialisation.multiple-hostnames.configuration = {
+            services.caddy.virtualHosts = {
+              "http://localhost:8080 http://localhost:8081" = { };
+            };
+          };
           specialisation.rfc42.configuration = {
             services.caddy.settings = {
               apps.http.servers.default = {
@@ -93,6 +98,7 @@ import ./make-test-python.nix (
         explicitConfigFile = "${nodes.webserver.system.build.toplevel}/specialisation/explicit-config-file";
         justReloadSystem = "${nodes.webserver.system.build.toplevel}/specialisation/config-reload";
         multipleConfigs = "${nodes.webserver.system.build.toplevel}/specialisation/multiple-configs";
+        multipleHostnames = "${nodes.webserver.system.build.toplevel}/specialisation/multiple-hostnames";
         rfc42Config = "${nodes.webserver.system.build.toplevel}/specialisation/rfc42";
         withPluginsConfig = "${nodes.webserver.system.build.toplevel}/specialisation/with-plugins";
       in
@@ -117,6 +123,13 @@ import ./make-test-python.nix (
             webserver.wait_for_open_port(8080)
             webserver.wait_for_open_port(8081)
 
+        with subtest("a virtual host with multiple hostnames works"):
+            webserver.succeed(
+                "${multipleHostnames}/bin/switch-to-configuration test >&2"
+            )
+            webserver.wait_for_open_port(8080)
+            webserver.wait_for_open_port(8081)
+
         with subtest("rfc42 settings config"):
             webserver.succeed(
                 "${rfc42Config}/bin/switch-to-configuration test >&2"
