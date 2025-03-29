From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.node-red: migrate to runTest
Date: Sat, 29 Mar 2025 23:23:54 +0000
Message-ID: <394465.patch.04456442cc59@nixpkgs.nixlore.dev>
In-Reply-To: <394465@nixpkgs.nixlore.dev>
References: <394465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394465/commits/04456442cc59bc259980efdc3cc260b7ac349262
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/node-red.nix  | 64 +++++++++++++++++++--------------------
 2 files changed, 32 insertions(+), 34 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f459cf4611d2..d6623d29ae12 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -846,7 +846,7 @@ in {
   };
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixseparatedebuginfod = handleTest ./nixseparatedebuginfod.nix {};
-  node-red = handleTest ./node-red.nix {};
+  node-red = runTest ./node-red.nix;
   nomad = runTest ./nomad.nix;
   non-default-filesystems = handleTest ./non-default-filesystems.nix {};
   non-switchable-system = runTest ./non-switchable-system.nix;
diff --git a/nixos/tests/node-red.nix b/nixos/tests/node-red.nix
index bb95246367c8..7361c6e884ed 100644
--- a/nixos/tests/node-red.nix
+++ b/nixos/tests/node-red.nix
@@ -1,38 +1,36 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "nodered";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ matthewcroughan ];
-    };
+{ pkgs, ... }:
+{
+  name = "nodered";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ matthewcroughan ];
+  };
 
-    nodes = {
-      client =
-        { config, pkgs, ... }:
-        {
-          environment.systemPackages = [ pkgs.curl ];
+  nodes = {
+    client =
+      { config, pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.curl ];
+      };
+    nodered =
+      { config, pkgs, ... }:
+      {
+        services.node-red = {
+          enable = true;
+          openFirewall = true;
         };
-      nodered =
-        { config, pkgs, ... }:
-        {
-          services.node-red = {
-            enable = true;
-            openFirewall = true;
-          };
-        };
-    };
+      };
+  };
 
-    testScript = ''
-      start_all()
-      nodered.wait_for_unit("node-red.service")
-      nodered.wait_for_open_port(1880)
+  testScript = ''
+    start_all()
+    nodered.wait_for_unit("node-red.service")
+    nodered.wait_for_open_port(1880)
 
-      client.wait_for_unit("multi-user.target")
+    client.wait_for_unit("multi-user.target")
 
-      with subtest("Check that the Node-RED webserver can be reached."):
-          assert "<title>Node-RED</title>" in client.succeed(
-              "curl -sSf http:/nodered:1880/ | grep title"
-          )
-    '';
-  }
-)
+    with subtest("Check that the Node-RED webserver can be reached."):
+        assert "<title>Node-RED</title>" in client.succeed(
+            "curl -sSf http:/nodered:1880/ | grep title"
+        )
+  '';
+}
