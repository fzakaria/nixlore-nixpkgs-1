From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] nixosTests.autobrr: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:13 +0000
Message-ID: <389675.patch.b1d55f037ed1@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/b1d55f037ed12a831cb9755f8d871320cbe7ea71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/autobrr.nix   | 40 +++++++++++++++++++--------------------
 2 files changed, 20 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8612b97d66ff..1f865782bf9c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -186,7 +186,7 @@ in {
   auth-mysql = runTest ./auth-mysql.nix;
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
-  autobrr = handleTest ./autobrr.nix {};
+  autobrr = runTest ./autobrr.nix;
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   ayatana-indicators = runTest ./ayatana-indicators.nix;
diff --git a/nixos/tests/autobrr.nix b/nixos/tests/autobrr.nix
index f73f7fbb0d4a..c6b820057272 100644
--- a/nixos/tests/autobrr.nix
+++ b/nixos/tests/autobrr.nix
@@ -1,25 +1,23 @@
-import ./make-test-python.nix (
-  { lib, ... }:
+{ lib, ... }:
 
-  {
-    name = "autobrr";
-    meta.maintainers = with lib.maintainers; [ av-gal ];
+{
+  name = "autobrr";
+  meta.maintainers = with lib.maintainers; [ av-gal ];
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.autobrr = {
-          enable = true;
-          # We create this secret in the Nix store (making it readable by everyone).
-          # DO NOT DO THIS OUTSIDE OF TESTS!!
-          secretFile = pkgs.writeText "session_secret" "not-secret";
-        };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.autobrr = {
+        enable = true;
+        # We create this secret in the Nix store (making it readable by everyone).
+        # DO NOT DO THIS OUTSIDE OF TESTS!!
+        secretFile = pkgs.writeText "session_secret" "not-secret";
       };
+    };
 
-    testScript = ''
-      machine.wait_for_unit("autobrr.service")
-      machine.wait_for_open_port(7474)
-      machine.succeed("curl --fail http://localhost:7474/")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_unit("autobrr.service")
+    machine.wait_for_open_port(7474)
+    machine.succeed("curl --fail http://localhost:7474/")
+  '';
+}
