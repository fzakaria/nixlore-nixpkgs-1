From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] nixosTests.auto-cpufreq: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:12 +0000
Message-ID: <389675.patch.48dda151d30d@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/48dda151d30d11086ba0fc25c3c01fffea75f90e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix    |  2 +-
 nixos/tests/auto-cpufreq.nix | 50 ++++++++++++++++--------------------
 2 files changed, 23 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0d933ca6e4f1..8612b97d66ff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -185,7 +185,7 @@ in {
   audiobookshelf = runTest ./audiobookshelf.nix;
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
-  auto-cpufreq = handleTest ./auto-cpufreq.nix {};
+  auto-cpufreq = runTest ./auto-cpufreq.nix;
   autobrr = handleTest ./autobrr.nix {};
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
diff --git a/nixos/tests/auto-cpufreq.nix b/nixos/tests/auto-cpufreq.nix
index 79129cf1ffaf..a86fe02bf098 100644
--- a/nixos/tests/auto-cpufreq.nix
+++ b/nixos/tests/auto-cpufreq.nix
@@ -1,33 +1,27 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
+{
+  name = "auto-cpufreq-server";
 
-  {
-    name = "auto-cpufreq-server";
-
-    nodes = {
-      machine =
-        { pkgs, ... }:
-        {
-          # service will still start but since vm inside qemu cpufreq adjustments
-          # cannot be made. This will resource in the following error but the service
-          # remains up:
-          #   ERROR:
-          #   Couldn't find any of the necessary scaling governors.
-          services.auto-cpufreq = {
-            enable = true;
-            settings = {
-              charger = {
-                turbo = "auto";
-              };
-            };
+  nodes = {
+    machine = {
+      # service will still start but since vm inside qemu cpufreq adjustments
+      # cannot be made. This will resource in the following error but the service
+      # remains up:
+      #   ERROR:
+      #   Couldn't find any of the necessary scaling governors.
+      services.auto-cpufreq = {
+        enable = true;
+        settings = {
+          charger = {
+            turbo = "auto";
           };
         };
+      };
     };
+  };
 
-    testScript = ''
-      machine.start()
-      machine.wait_for_unit("auto-cpufreq.service")
-      machine.succeed("auto-cpufreq --force reset")
-    '';
-  }
-)
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("auto-cpufreq.service")
+    machine.succeed("auto-cpufreq --force reset")
+  '';
+}
