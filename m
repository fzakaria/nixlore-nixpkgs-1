From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.firefly-iii-data-importer: migrate to runTest
Date: Mon, 31 Mar 2025 21:00:16 +0000
Message-ID: <395013.patch.e8ea207b5f30@nixpkgs.nixlore.dev>
In-Reply-To: <395013@nixpkgs.nixlore.dev>
References: <395013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395013/commits/e8ea207b5f3043f77a6f6e7acb6131dfda9236d8
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix                 |  2 +-
 nixos/tests/firefly-iii-data-importer.nix | 43 +++++++++++------------
 2 files changed, 21 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b9b58e3d7ff6..ec0935a3e3dc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -399,7 +399,7 @@ in {
   filesender = handleTest ./filesender.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = runTest ./firefly-iii.nix;
-  firefly-iii-data-importer = handleTest ./firefly-iii-data-importer.nix {};
+  firefly-iii-data-importer = runTest ./firefly-iii-data-importer.nix;
   firefox = runTest {
     imports = [./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox;
diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
index aba41576d797..d43a30650bc2 100644
--- a/nixos/tests/firefly-iii-data-importer.nix
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -1,27 +1,24 @@
-import ./make-test-python.nix (
-  { lib, ... }:
+{ lib, ... }:
+{
+  name = "firefly-iii-data-importer";
+  meta.maintainers = [ lib.maintainers.savyajha ];
 
-  {
-    name = "firefly-iii-data-importer";
-    meta.maintainers = [ lib.maintainers.savyajha ];
-
-    nodes.dataImporter =
-      { ... }:
-      {
-        services.firefly-iii-data-importer = {
-          enable = true;
-          enableNginx = true;
-          settings = {
-            LOG_CHANNEL = "stdout";
-            USE_CACHE = true;
-          };
+  nodes.dataImporter =
+    { ... }:
+    {
+      services.firefly-iii-data-importer = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          LOG_CHANNEL = "stdout";
+          USE_CACHE = true;
         };
       };
+    };
 
-    testScript = ''
-      dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
-      dataImporter.wait_for_unit("nginx.service")
-      dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")
-    '';
-  }
-)
+  testScript = ''
+    dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
+    dataImporter.wait_for_unit("nginx.service")
+    dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")
+  '';
+}
