From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] nixosTests.zoneminder: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:39 +0000
Message-ID: <389964.patch.7c443382b23e@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/7c443382b23edc25b999493d8062c5e98f202975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix  |  2 +-
 nixos/tests/zoneminder.nix | 42 ++++++++++++++++++--------------------
 2 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 99e80f0ec537..5bad50b737d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1315,7 +1315,7 @@ in {
     _module.args.package = pkgs.zigbee2mqtt_2;
   };
   zipline = handleTest ./zipline.nix {};
-  zoneminder = handleTest ./zoneminder.nix {};
+  zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
diff --git a/nixos/tests/zoneminder.nix b/nixos/tests/zoneminder.nix
index 7a32ff8bb8bb..da0484a6615b 100644
--- a/nixos/tests/zoneminder.nix
+++ b/nixos/tests/zoneminder.nix
@@ -1,26 +1,24 @@
-import ./make-test-python.nix (
-  { lib, ... }:
+{ lib, ... }:
 
-  {
-    name = "zoneminder";
-    meta.maintainers = with lib.maintainers; [ danielfullmer ];
+{
+  name = "zoneminder";
+  meta.maintainers = with lib.maintainers; [ danielfullmer ];
 
-    nodes.machine =
-      { ... }:
-      {
-        services.zoneminder = {
-          enable = true;
-          database.createLocally = true;
-          database.username = "zoneminder";
-        };
-        time.timeZone = "America/New_York";
+  nodes.machine =
+    { ... }:
+    {
+      services.zoneminder = {
+        enable = true;
+        database.createLocally = true;
+        database.username = "zoneminder";
       };
+      time.timeZone = "America/New_York";
+    };
 
-    testScript = ''
-      machine.wait_for_unit("zoneminder.service")
-      machine.wait_for_unit("nginx.service")
-      machine.wait_for_open_port(8095)
-      machine.succeed("curl --fail http://localhost:8095/")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_unit("zoneminder.service")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(8095)
+    machine.succeed("curl --fail http://localhost:8095/")
+  '';
+}
