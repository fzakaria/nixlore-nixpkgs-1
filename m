From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rathole: migrate to runTest
Date: Mon, 10 Mar 2025 20:44:18 +0000
Message-ID: <388804.patch.f6c293d733bb@nixpkgs.nixlore.dev>
In-Reply-To: <388804@nixpkgs.nixlore.dev>
References: <388804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388804/commits/f6c293d733bbc0e8eb0ed2f34b2cecce6911d213
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/rathole.nix   | 90 +++++++++++++++++++--------------------
 2 files changed, 46 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c860c8a6a782..31375e829d97 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -969,7 +969,7 @@ in {
   radicle = runTest ./radicle.nix;
   ragnarwm = handleTest ./ragnarwm.nix {};
   rasdaemon = handleTest ./rasdaemon.nix {};
-  rathole = handleTest ./rathole.nix {};
+  rathole = runTest ./rathole.nix;
   readarr = handleTest ./readarr.nix {};
   realm = handleTest ./realm.nix {};
   readeck = runTest ./readeck.nix;
diff --git a/nixos/tests/rathole.nix b/nixos/tests/rathole.nix
index 56d7a0129f80..a6c11af62888 100644
--- a/nixos/tests/rathole.nix
+++ b/nixos/tests/rathole.nix
@@ -1,43 +1,44 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
+{ lib, ... }:
 
-  let
-    successMessage = "Success 3333115147933743662";
-  in
-  {
-    name = "rathole";
-    meta.maintainers = with lib.maintainers; [ xokdvium ];
-    nodes = {
-      server = {
-        networking = {
-          useNetworkd = true;
-          useDHCP = false;
-          firewall.enable = false;
-        };
+let
+  successMessage = "Success 3333115147933743662";
+in
+{
+  name = "rathole";
+  meta.maintainers = with lib.maintainers; [ xokdvium ];
+  nodes = {
+    server = {
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        firewall.enable = false;
+      };
 
-        systemd.network.networks."01-eth1" = {
-          name = "eth1";
-          networkConfig.Address = "10.0.0.1/24";
-        };
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.1/24";
+      };
 
-        services.rathole = {
-          enable = true;
-          role = "server";
-          settings = {
-            server = {
-              bind_addr = "0.0.0.0:2333";
-              services = {
-                success-message = {
-                  bind_addr = "0.0.0.0:80";
-                  token = "hunter2";
-                };
+      services.rathole = {
+        enable = true;
+        role = "server";
+        settings = {
+          server = {
+            bind_addr = "0.0.0.0:2333";
+            services = {
+              success-message = {
+                bind_addr = "0.0.0.0:80";
+                token = "hunter2";
               };
             };
           };
         };
       };
+    };
 
-      client = {
+    client =
+      { pkgs, ... }:
+      {
         networking = {
           useNetworkd = true;
           useDHCP = false;
@@ -72,18 +73,17 @@ import ./make-test-python.nix (
           };
         };
       };
-    };
+  };
 
-    testScript = ''
-      start_all()
-      server.wait_for_unit("rathole.service")
-      server.wait_for_open_port(2333)
-      client.wait_for_unit("rathole.service")
-      server.wait_for_open_port(80)
-      response = server.succeed("curl http://127.0.0.1/success-message.txt")
-      assert "${successMessage}" in response, "Got invalid response"
-      response = client.succeed("curl http://10.0.0.1/success-message.txt")
-      assert "${successMessage}" in response, "Got invalid response"
-    '';
-  }
-)
+  testScript = ''
+    start_all()
+    server.wait_for_unit("rathole.service")
+    server.wait_for_open_port(2333)
+    client.wait_for_unit("rathole.service")
+    server.wait_for_open_port(80)
+    response = server.succeed("curl http://127.0.0.1/success-message.txt")
+    assert "${successMessage}" in response, "Got invalid response"
+    response = client.succeed("curl http://10.0.0.1/success-message.txt")
+    assert "${successMessage}" in response, "Got invalid response"
+  '';
+}
