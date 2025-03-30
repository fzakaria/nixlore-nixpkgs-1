From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.varnish{75,76,60}: migrate to runTest
Date: Sun, 30 Mar 2025 16:24:53 +0000
Message-ID: <394659.patch.26497c83515c@nixpkgs.nixlore.dev>
In-Reply-To: <394659@nixpkgs.nixlore.dev>
References: <394659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394659/commits/26497c83515ca906f083a79d571b0541cd0e7cd9
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  15 ++++--
 nixos/tests/varnish.nix   | 109 ++++++++++++++++++--------------------
 2 files changed, 63 insertions(+), 61 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e9f6f0f9585e..9753a8ecb366 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1277,9 +1277,18 @@ in {
   ustreamer = handleTest ./ustreamer.nix {};
   uwsgi = handleTest ./uwsgi.nix {};
   v2ray = handleTest ./v2ray.nix {};
-  varnish60 = handleTest ./varnish.nix { package = pkgs.varnish60; };
-  varnish75 = handleTest ./varnish.nix { package = pkgs.varnish75; };
-  varnish76 = handleTest ./varnish.nix { package = pkgs.varnish76; };
+  varnish60 = runTest {
+    imports = [ ./varnish.nix ];
+    _module.args.package = pkgs.varnish60;
+  };
+  varnish75 = runTest {
+    imports = [ ./varnish.nix ];
+    _module.args.package = pkgs.varnish75;
+  };
+  varnish76 = runTest {
+    imports = [ ./varnish.nix ];
+    _module.args.package = pkgs.varnish76;
+  };
   vault = handleTest ./vault.nix {};
   vault-agent = handleTest ./vault-agent.nix {};
   vault-dev = handleTest ./vault-dev.nix {};
diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
index ee60a9e392fa..8fa18da31236 100644
--- a/nixos/tests/varnish.nix
+++ b/nixos/tests/varnish.nix
@@ -1,67 +1,60 @@
+{ pkgs, package, ... }:
+let
+  testPath = pkgs.hello;
+in
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../.. { inherit system; },
-  package,
-}:
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  let
-    testPath = pkgs.hello;
-  in
-  {
-    name = "varnish";
-    meta = {
-      maintainers = [ ];
-    };
-
-    nodes = {
-      varnish =
-        { config, pkgs, ... }:
-        {
-          services.nix-serve = {
-            enable = true;
-          };
-
-          services.varnish = {
-            inherit package;
-            enable = true;
-            http_address = "0.0.0.0:80";
-            config = ''
-              vcl 4.0;
-
-              backend nix-serve {
-                .host = "127.0.0.1";
-                .port = "${toString config.services.nix-serve.port}";
-              }
-            '';
-          };
+  name = "varnish";
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes = {
+    varnish =
+      { config, pkgs, ... }:
+      {
+        services.nix-serve = {
+          enable = true;
+        };
 
-          networking.firewall.allowedTCPPorts = [ 80 ];
-          system.extraDependencies = [ testPath ];
+        services.varnish = {
+          inherit package;
+          enable = true;
+          http_address = "0.0.0.0:80";
+          config = ''
+            vcl 4.0;
+
+            backend nix-serve {
+              .host = "127.0.0.1";
+              .port = "${toString config.services.nix-serve.port}";
+            }
+          '';
         };
 
-      client =
-        { lib, ... }:
-        {
-          nix.settings = {
-            require-sigs = false;
-            substituters = lib.mkForce [ "http://varnish" ];
-          };
+        networking.firewall.allowedTCPPorts = [ 80 ];
+        system.extraDependencies = [ testPath ];
+      };
+
+    client =
+      { lib, ... }:
+      {
+        nix.settings = {
+          require-sigs = false;
+          substituters = lib.mkForce [ "http://varnish" ];
         };
-    };
+      };
+  };
 
-    testScript = ''
-      start_all()
-      varnish.wait_for_open_port(80)
+  testScript = ''
+    start_all()
+    varnish.wait_for_open_port(80)
 
-      client.wait_until_succeeds("curl -f http://varnish/nix-cache-info");
+    client.wait_until_succeeds("curl -f http://varnish/nix-cache-info");
 
-      client.wait_until_succeeds("nix-store -r ${testPath}")
-      client.succeed("${testPath}/bin/hello")
+    client.wait_until_succeeds("nix-store -r ${testPath}")
+    client.succeed("${testPath}/bin/hello")
 
-      output = varnish.succeed("varnishadm status")
-      print(output)
-      assert "Child in state running" in output, "Unexpected varnishadm response"
-    '';
-  }
-)
+    output = varnish.succeed("varnishadm status")
+    print(output)
+    assert "Child in state running" in output, "Unexpected varnishadm response"
+  '';
+}
