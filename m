From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] nixosTests.zipline: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:40 +0000
Message-ID: <389964.patch.75702914a715@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/75702914a71518ab6108e66484f9e1c5b99052ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/zipline.nix   | 70 +++++++++++++++++++--------------------
 2 files changed, 35 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5bad50b737d0..829a5a645971 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1314,7 +1314,7 @@ in {
     imports = [ ./zigbee2mqtt.nix ];
     _module.args.package = pkgs.zigbee2mqtt_2;
   };
-  zipline = handleTest ./zipline.nix {};
+  zipline = runTest ./zipline.nix;
   zoneminder = runTest ./zoneminder.nix;
   zookeeper = runTest ./zookeeper.nix;
   zram-generator = runTest ./zram-generator.nix;
diff --git a/nixos/tests/zipline.nix b/nixos/tests/zipline.nix
index f72d6dcca7c7..dfda9230ea7c 100644
--- a/nixos/tests/zipline.nix
+++ b/nixos/tests/zipline.nix
@@ -1,44 +1,42 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "zipline";
-    meta.maintainers = with lib.maintainers; [ defelo ];
+{ lib, ... }:
+{
+  name = "zipline";
+  meta.maintainers = with lib.maintainers; [ defelo ];
 
-    nodes.machine = {
-      services.zipline = {
-        enable = true;
-        settings = {
-          CORE_HOSTNAME = "127.0.0.1";
-          CORE_PORT = 8000;
-        };
-        environmentFiles = [
-          (builtins.toFile "zipline.env" ''
-            CORE_SECRET=DMlouex3W0QLRbVwkUafNnNws5jpgRDX
-          '')
-        ];
+  nodes.machine = {
+    services.zipline = {
+      enable = true;
+      settings = {
+        CORE_HOSTNAME = "127.0.0.1";
+        CORE_PORT = 8000;
       };
-
-      networking.hosts."127.0.0.1" = [ "zipline.local" ];
+      environmentFiles = [
+        (builtins.toFile "zipline.env" ''
+          CORE_SECRET=DMlouex3W0QLRbVwkUafNnNws5jpgRDX
+        '')
+      ];
     };
 
-    testScript = ''
-      import json
-      import re
+    networking.hosts."127.0.0.1" = [ "zipline.local" ];
+  };
+
+  testScript = ''
+    import json
+    import re
 
-      machine.wait_for_unit("zipline.service")
-      machine.wait_for_open_port(8000)
+    machine.wait_for_unit("zipline.service")
+    machine.wait_for_open_port(8000)
 
-      resp = machine.succeed("curl zipline.local:8000/api/setup -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
-      data = json.loads(resp.splitlines()[-1])
-      assert data["firstSetup"] is True
-      assert data["user"]["username"] == "administrator"
-      assert data["user"]["role"] == "SUPERADMIN"
+    resp = machine.succeed("curl zipline.local:8000/api/setup -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
+    data = json.loads(resp.splitlines()[-1])
+    assert data["firstSetup"] is True
+    assert data["user"]["username"] == "administrator"
+    assert data["user"]["role"] == "SUPERADMIN"
 
-      resp = machine.succeed("curl zipline.local:8000/api/auth/login -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
+    resp = machine.succeed("curl zipline.local:8000/api/auth/login -v -X POST -H 'Content-Type: application/json' -d '{\"username\": \"administrator\", \"password\": \"password\"}' 2>&1")
 
-      assert (cookie := re.search(r"(?m)^< set-cookie: ([^;]*)", resp))
-      resp = machine.succeed(f"curl zipline.local:8000/api/user -H 'Cookie: {cookie[1]}'")
-      assert json.loads(resp)["user"]["id"] == data["user"]["id"]
-    '';
-  }
-)
+    assert (cookie := re.search(r"(?m)^< set-cookie: ([^;]*)", resp))
+    resp = machine.succeed(f"curl zipline.local:8000/api/user -H 'Cookie: {cookie[1]}'")
+    assert json.loads(resp)["user"]["id"] == data["user"]["id"]
+  '';
+}
