From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] nixosTests.zeronet-conservancy: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:41 +0000
Message-ID: <389964.patch.052ef614f690@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/052ef614f6900a6296df1162526b338d398dfa9c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix           |  2 +-
 nixos/tests/zeronet-conservancy.nix | 45 +++++++++++++++--------------
 2 files changed, 24 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 829a5a645971..b583e3b390c3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1304,7 +1304,7 @@ in {
   your_spotify = handleTest ./your_spotify.nix {};
   zammad = handleTest ./zammad.nix {};
   zenohd = handleTest ./zenohd.nix {};
-  zeronet-conservancy = handleTest ./zeronet-conservancy.nix {};
+  zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = handleTest ./zfs.nix {};
   zigbee2mqtt_1 = runTest {
     imports = [ ./zigbee2mqtt.nix ];
diff --git a/nixos/tests/zeronet-conservancy.nix b/nixos/tests/zeronet-conservancy.nix
index 1c906d80a317..674712e3fe6a 100644
--- a/nixos/tests/zeronet-conservancy.nix
+++ b/nixos/tests/zeronet-conservancy.nix
@@ -1,30 +1,31 @@
+{
+  lib,
+  ...
+}:
 let
   port = 43110;
 in
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "zeronet-conservancy";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ fgaz ];
-    };
+{
+  name = "zeronet-conservancy";
+  meta = with lib.maintainers; {
+    maintainers = [ fgaz ];
+  };
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        services.zeronet = {
-          enable = true;
-          package = pkgs.zeronet-conservancy;
-          inherit port;
-        };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.zeronet = {
+        enable = true;
+        package = pkgs.zeronet-conservancy;
+        inherit port;
       };
+    };
 
-    testScript = ''
-      machine.wait_for_unit("zeronet.service")
+  testScript = ''
+    machine.wait_for_unit("zeronet.service")
 
-      machine.wait_for_open_port(${toString port})
+    machine.wait_for_open_port(${toString port})
 
-      machine.succeed("curl --fail -H 'Accept: text/html, application/xml, */*' localhost:${toString port}/Stats")
-    '';
-  }
-)
+    machine.succeed("curl --fail -H 'Accept: text/html, application/xml, */*' localhost:${toString port}/Stats")
+  '';
+}
