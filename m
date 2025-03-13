From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] nixosTests.apcupsd: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:03 +0000
Message-ID: <389675.patch.884c15c72f91@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/884c15c72f910339f36a5797708afd45198914d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/apcupsd.nix   | 74 +++++++++++++++++++--------------------
 2 files changed, 37 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 98ecb5d40554..825cffac0aa9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -169,7 +169,7 @@ in {
   angie-api = runTest ./angie-api.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
-  apcupsd = handleTest ./apcupsd.nix {};
+  apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
diff --git a/nixos/tests/apcupsd.nix b/nixos/tests/apcupsd.nix
index 041103252efb..dfe27d681fdc 100644
--- a/nixos/tests/apcupsd.nix
+++ b/nixos/tests/apcupsd.nix
@@ -2,45 +2,43 @@ let
   # arbitrary address
   ipAddr = "192.168.42.42";
 in
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "apcupsd";
-    meta.maintainers = with lib.maintainers; [ bjornfor ];
+{ lib, ... }:
+{
+  name = "apcupsd";
+  meta.maintainers = with lib.maintainers; [ bjornfor ];
 
-    nodes = {
-      machine = {
-        services.apcupsd = {
-          enable = true;
-          configText = ''
-            UPSTYPE usb
-            BATTERYLEVEL 42
-            # Configure NISIP so that the only way apcaccess can work is to read
-            # this config.
-            NISIP ${ipAddr}
-          '';
-        };
-        networking.interfaces.eth1 = {
-          ipv4.addresses = [
-            {
-              address = ipAddr;
-              prefixLength = 24;
-            }
-          ];
-        };
+  nodes = {
+    machine = {
+      services.apcupsd = {
+        enable = true;
+        configText = ''
+          UPSTYPE usb
+          BATTERYLEVEL 42
+          # Configure NISIP so that the only way apcaccess can work is to read
+          # this config.
+          NISIP ${ipAddr}
+        '';
+      };
+      networking.interfaces.eth1 = {
+        ipv4.addresses = [
+          {
+            address = ipAddr;
+            prefixLength = 24;
+          }
+        ];
       };
     };
+  };
 
-    # Check that the service starts, that the CLI (apcaccess) works and that it
-    # uses the config (ipAddr) defined in the service config.
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("apcupsd.service")
-      machine.wait_for_open_port(3551, "${ipAddr}")
-      res = machine.succeed("apcaccess")
-      expect_line="MBATTCHG : 42 Percent"
-      assert "MBATTCHG : 42 Percent" in res, f"expected apcaccess output to contain '{expect_line}' but got '{res}'"
-      machine.shutdown()
-    '';
-  }
-)
+  # Check that the service starts, that the CLI (apcaccess) works and that it
+  # uses the config (ipAddr) defined in the service config.
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("apcupsd.service")
+    machine.wait_for_open_port(3551, "${ipAddr}")
+    res = machine.succeed("apcaccess")
+    expect_line="MBATTCHG : 42 Percent"
+    assert "MBATTCHG : 42 Percent" in res, f"expected apcaccess output to contain '{expect_line}' but got '{res}'"
+    machine.shutdown()
+  '';
+}
