From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/envoy: migrate to runTests
Date: Mon, 31 Mar 2025 21:49:10 +0000
Message-ID: <395023.patch.6ac38abf29cc@nixpkgs.nixlore.dev>
In-Reply-To: <395023@nixpkgs.nixlore.dev>
References: <395023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395023/commits/6ac38abf29cc60f2e4c7b405692dfa0b03afe60d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   5 +-
 nixos/tests/envoy.nix     | 108 +++++++++++++++++++-------------------
 2 files changed, 57 insertions(+), 56 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fc31d6f5909..ac99791699b2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -407,7 +407,10 @@ in
   enlightenment = handleTest ./enlightenment.nix { };
   env = handleTest ./env.nix { };
   envfs = handleTest ./envfs.nix { };
-  envoy = handleTest ./envoy.nix { };
+  envoy = runTest {
+    imports = [ ./envoy.nix ];
+    _module.args.envoyPackage = pkgs.envoy;
+  };
   ergo = handleTest ./ergo.nix { };
   ergochat = handleTest ./ergochat.nix { };
   eris-server = handleTest ./eris-server.nix { };
diff --git a/nixos/tests/envoy.nix b/nixos/tests/envoy.nix
index d669b2bb718f..6cbf782a421f 100644
--- a/nixos/tests/envoy.nix
+++ b/nixos/tests/envoy.nix
@@ -1,62 +1,60 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "envoy";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ cameronnemo ];
-    };
+{ envoyPackage, lib, ... }:
+{
+  name = envoyPackage.pname;
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.envoy.enable = true;
-        services.envoy.settings = {
-          admin = {
-            access_log_path = "/dev/null";
-            address = {
-              socket_address = {
-                protocol = "TCP";
-                address = "127.0.0.1";
-                port_value = 80;
-              };
-            };
-          };
-          static_resources = {
-            listeners = [ ];
-            clusters = [ ];
+  meta = with lib.maintainers; {
+    maintainers = [ cameronnemo ];
+  };
+
+  nodes.machine = {
+    services.envoy.enable = true;
+    services.envoy.package = envoyPackage;
+    services.envoy.settings = {
+      admin = {
+        access_log_path = "/dev/null";
+        address = {
+          socket_address = {
+            protocol = "TCP";
+            address = "127.0.0.1";
+            port_value = 80;
           };
         };
-        specialisation = {
-          withoutConfigValidation.configuration =
-            { ... }:
-            {
-              services.envoy = {
-                requireValidConfig = false;
-                settings.admin.access_log_path = lib.mkForce "/var/log/envoy/access.log";
-              };
-            };
-        };
       };
+      static_resources = {
+        listeners = [ ];
+        clusters = [ ];
+      };
+    };
+    specialisation = {
+      withoutConfigValidation.configuration =
+        { ... }:
+        {
+          services.envoy = {
+            requireValidConfig = false;
+            settings.admin.access_log_path = lib.mkForce "/var/log/envoy/access.log";
+          };
+        };
+    };
+  };
 
-    testScript =
-      { nodes, ... }:
-      let
-        specialisations = "${nodes.machine.system.build.toplevel}/specialisation";
-      in
-      ''
-        machine.start()
+  testScript =
+    { nodes, ... }:
+    let
+      specialisations = "${nodes.machine.system.build.toplevel}/specialisation";
+    in
+    ''
+      machine.start()
 
-        with subtest("envoy.service starts and responds with ready"):
-          machine.wait_for_unit("envoy.service")
-          machine.wait_for_open_port(80)
-          machine.wait_until_succeeds("curl -fsS localhost:80/ready")
+      with subtest("envoy.service starts and responds with ready"):
+        machine.wait_for_unit("envoy.service")
+        machine.wait_for_open_port(80)
+        machine.wait_until_succeeds("curl -fsS localhost:80/ready")
 
-        with subtest("envoy.service works with config path not available at eval time"):
-          machine.succeed('${specialisations}/withoutConfigValidation/bin/switch-to-configuration test')
-          machine.wait_for_unit("envoy.service")
-          machine.wait_for_open_port(80)
-          machine.wait_until_succeeds("curl -fsS localhost:80/ready")
-          machine.succeed('test -f /var/log/envoy/access.log')
-      '';
-  }
-)
+      with subtest("envoy.service works with config path not available at eval time"):
+        machine.succeed('${specialisations}/withoutConfigValidation/bin/switch-to-configuration test')
+        machine.wait_for_unit("envoy.service")
+        machine.wait_for_open_port(80)
+        machine.wait_until_succeeds("curl -fsS localhost:80/ready")
+        machine.succeed('test -f /var/log/envoy/access.log')
+    '';
+}
