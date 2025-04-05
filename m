From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.wastebin: migrate to runTest
Date: Sat, 05 Apr 2025 16:19:03 +0000
Message-ID: <396374.patch.48232ce3d84a@nixpkgs.nixlore.dev>
In-Reply-To: <396374@nixpkgs.nixlore.dev>
References: <396374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396374/commits/48232ce3d84a8c506193fd2c10b69fe037455166
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/wastebin.nix  | 38 ++++++++++++++++++--------------------
 2 files changed, 19 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c71655064c11..c9de7c0c0249 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1412,7 +1412,7 @@ in
   wakapi = runTest ./wakapi.nix;
   warzone2100 = handleTest ./warzone2100.nix { };
   wasabibackend = handleTest ./wasabibackend.nix { };
-  wastebin = handleTest ./wastebin.nix { };
+  wastebin = runTest ./wastebin.nix;
   watchdogd = handleTest ./watchdogd.nix { };
   webhook = runTest ./webhook.nix;
   weblate = handleTest ./web-apps/weblate.nix { };
diff --git a/nixos/tests/wastebin.nix b/nixos/tests/wastebin.nix
index dde1f658b948..79d05229eb7f 100644
--- a/nixos/tests/wastebin.nix
+++ b/nixos/tests/wastebin.nix
@@ -1,24 +1,22 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "wastebin";
+{ lib, ... }:
+{
+  name = "wastebin";
 
-    meta = {
-      maintainers = with lib.maintainers; [ pinpox ];
-    };
+  meta = {
+    maintainers = with lib.maintainers; [ pinpox ];
+  };
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.wastebin = {
-          enable = true;
-        };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.wastebin = {
+        enable = true;
       };
+    };
 
-    testScript = ''
-      machine.wait_for_unit("wastebin.service")
-      machine.wait_for_open_port(8088)
-      machine.succeed("curl --fail http://localhost:8088/")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_unit("wastebin.service")
+    machine.wait_for_open_port(8088)
+    machine.succeed("curl --fail http://localhost:8088/")
+  '';
+}
