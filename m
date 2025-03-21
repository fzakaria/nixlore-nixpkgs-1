From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.freenet: migrate to runTest
Date: Fri, 21 Mar 2025 16:09:10 +0000
Message-ID: <391886.patch.699c1f4c7ac8@nixpkgs.nixlore.dev>
In-Reply-To: <391886@nixpkgs.nixlore.dev>
References: <391886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391886/commits/699c1f4c7ac8a8f6ce0571c6aa2737d0270e6992
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/freenet.nix   | 39 ++++++++++++++++++---------------------
 2 files changed, 19 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 572c0c4f5a1c..ab338a06ffe4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -492,7 +492,7 @@ in
     inherit runTest;
     forgejoPackage = pkgs.forgejo-lts;
   };
-  freenet = handleTest ./freenet.nix { };
+  freenet = runTest ./freenet.nix;
   freeswitch = handleTest ./freeswitch.nix { };
   freetube = discoverTests (import ./freetube.nix);
   freshrss = handleTest ./freshrss { };
diff --git a/nixos/tests/freenet.nix b/nixos/tests/freenet.nix
index 8f6caf8160ca..d57b55401267 100644
--- a/nixos/tests/freenet.nix
+++ b/nixos/tests/freenet.nix
@@ -1,24 +1,21 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "freenet";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ nagy ];
-    };
+{ lib, ... }:
+
+{
+  name = "freenet";
+  meta = {
+    maintainers = with lib.maintainers; [ nagy ];
+  };
 
-    nodes = {
-      machine =
-        { ... }:
-        {
-          services.freenet.enable = true;
-        };
+  nodes = {
+    machine = {
+      services.freenet.enable = true;
     };
+  };
 
-    testScript = ''
-      machine.wait_for_unit("freenet.service")
-      machine.wait_for_open_port(8888)
-      machine.wait_until_succeeds("curl -sfL http://localhost:8888/ | grep Freenet")
-      machine.succeed("systemctl stop freenet")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_unit("freenet.service")
+    machine.wait_for_open_port(8888)
+    machine.wait_until_succeeds("curl -sfL http://localhost:8888/ | grep Freenet")
+    machine.succeed("systemctl stop freenet")
+  '';
+}
