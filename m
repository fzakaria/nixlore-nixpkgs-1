From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] WIP: Add prometheus-adguardhome-exporter test
Date: Fri, 24 May 2024 13:44:38 +0000
Message-ID: <314291.patch.0b8dd23313cd@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/0b8dd23313cdf82f1bec95c702d2ad462fdc67e8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/tests/prometheus-exporters.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 56569c4de2c8..2223ad431e41 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -59,6 +59,37 @@ let
   */
 
   exporterTests = {
+    adguard =
+    let
+      testUsername = "test";
+      testPassword = "testpass";
+      exporterPort = 9899;
+    in
+    {
+      exporterConfig = {
+        enable = true;
+        port = exporterPort;
+        extraOpts.username = testUsername;
+      };
+      metricProvider = {
+        services.adguardhome = {
+          enable = true;
+          settings.bind_port = 3000;
+          settings.bind_host = "0.0.0.0";
+          settings.users = [
+            { name = testUsername; password = testPassword; }
+          ];
+        };
+      };
+      exporterTest = ''
+        wait_for_unit("adguardhome.service")
+        wait_for_open_port(3000)
+        wait_for_unit("prometheus-adguard-exporter.service")
+        wait_for_open_port(${toString exporterPort})
+        succeed("curl -sSf http://localhost:${toString exporterPort}/metrics | grep 'adguardhome_info'")
+      '';
+    };
+
     apcupsd = {
       exporterConfig = {
         enable = true;
