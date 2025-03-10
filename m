From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests/pinnwand: migrate to runTest
Date: Mon, 10 Mar 2025 19:34:58 +0000
Message-ID: <388795.patch.dd7cee4f04a8@nixpkgs.nixlore.dev>
In-Reply-To: <388795@nixpkgs.nixlore.dev>
References: <388795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388795/commits/dd7cee4f04a8b708a1f2bd8dfb8e2acdc10816aa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873.
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/pinnwand.nix  | 199 +++++++++++++++++++-------------------
 2 files changed, 101 insertions(+), 100 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 18599437c825..c860c8a6a782 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -903,7 +903,7 @@ in {
   phylactery = handleTest ./web-apps/phylactery.nix {};
   pict-rs = handleTest ./pict-rs.nix {};
   pingvin-share = handleTest ./pingvin-share.nix {} ;
-  pinnwand = handleTest ./pinnwand.nix {};
+  pinnwand = runTest ./pinnwand.nix;
   plantuml-server = handleTest ./plantuml-server.nix {};
   plasma-bigscreen = handleTest ./plasma-bigscreen.nix {};
   plasma5 = handleTest ./plasma5.nix {};
diff --git a/nixos/tests/pinnwand.nix b/nixos/tests/pinnwand.nix
index 0d3d9083c6ac..e7e62ee7dacc 100644
--- a/nixos/tests/pinnwand.nix
+++ b/nixos/tests/pinnwand.nix
@@ -1,102 +1,103 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-    port = 8000;
-    baseUrl = "http://server:${toString port}";
-  in
-  {
-    name = "pinnwand";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ hexa ];
-    };
-
-    nodes = {
-      server =
-        { config, ... }:
-        {
-          networking.firewall.allowedTCPPorts = [
-            port
-          ];
-
-          services.pinnwand = {
-            enable = true;
-            port = port;
-          };
+{
+  pkgs,
+  ...
+}:
+let
+  port = 8000;
+  baseUrl = "http://server:${toString port}";
+in
+{
+  name = "pinnwand";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hexa ];
+  };
+
+  nodes = {
+    server =
+      { config, ... }:
+      {
+        networking.firewall.allowedTCPPorts = [
+          port
+        ];
+
+        services.pinnwand = {
+          enable = true;
+          port = port;
         };
-
-      client =
-        { pkgs, ... }:
-        {
-          environment.systemPackages = [
-            pkgs.steck
-
-            (pkgs.writers.writePython3Bin "setup-steck.py"
-              {
-                libraries = with pkgs.python3.pkgs; [
-                  appdirs
-                  toml
-                ];
-                flakeIgnore = [
-                  "E501"
-                ];
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.steck
+
+          (pkgs.writers.writePython3Bin "setup-steck.py"
+            {
+              libraries = with pkgs.python3.pkgs; [
+                appdirs
+                toml
+              ];
+              flakeIgnore = [
+                "E501"
+              ];
+            }
+            ''
+              import appdirs
+              import toml
+              import os
+
+              CONFIG = {
+                  "base": "${baseUrl}/",
+                  "confirm": False,
+                  "magic": True,
+                  "ignore": True
               }
-              ''
-                import appdirs
-                import toml
-                import os
-
-                CONFIG = {
-                    "base": "${baseUrl}/",
-                    "confirm": False,
-                    "magic": True,
-                    "ignore": True
-                }
-
-                os.makedirs(appdirs.user_config_dir('steck'))
-                with open(os.path.join(appdirs.user_config_dir('steck'), 'steck.toml'), "w") as fd:
-                    toml.dump(CONFIG, fd)
-              ''
-            )
-          ];
-        };
-    };
-
-    testScript = ''
-      start_all()
-
-      server.wait_for_unit("pinnwand.service")
-      client.wait_for_unit("network.target")
-
-      # create steck.toml config file
-      client.succeed("setup-steck.py")
-
-      # wait until the server running pinnwand is reachable
-      client.wait_until_succeeds("ping -c1 server")
-
-      # make sure pinnwand is listening
-      server.wait_for_open_port(${toString port})
-
-      # send the contents of /etc/machine-id
-      response = client.succeed("steck paste /etc/machine-id")
-
-      # parse the steck response
-      raw_url = None
-      removal_link = None
-      for line in response.split("\n"):
-          if line.startswith("View link:"):
-              raw_url = f"${baseUrl}/raw/{line.split('/')[-1]}"
-          if line.startswith("Removal link:"):
-              removal_link = line.split(":", 1)[1]
-
-      # check whether paste matches what we sent
-      client.succeed(f"curl {raw_url} > /tmp/machine-id")
-      client.succeed("diff /tmp/machine-id /etc/machine-id")
-
-      # remove paste and check that it's not available any more
-      client.succeed(f"curl {removal_link}")
-      client.fail(f"curl --fail {raw_url}")
 
-      server.log(server.execute("systemd-analyze security pinnwand | grep '✗'")[1])
-    '';
-  }
-)
+              os.makedirs(appdirs.user_config_dir('steck'))
+              with open(os.path.join(appdirs.user_config_dir('steck'), 'steck.toml'), "w") as fd:
+                  toml.dump(CONFIG, fd)
+            ''
+          )
+        ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("pinnwand.service")
+    client.wait_for_unit("network.target")
+
+    # create steck.toml config file
+    client.succeed("setup-steck.py")
+
+    # wait until the server running pinnwand is reachable
+    client.wait_until_succeeds("ping -c1 server")
+
+    # make sure pinnwand is listening
+    server.wait_for_open_port(${toString port})
+
+    # send the contents of /etc/machine-id
+    response = client.succeed("steck paste /etc/machine-id")
+
+    # parse the steck response
+    raw_url = None
+    removal_link = None
+    for line in response.split("\n"):
+        if line.startswith("View link:"):
+            raw_url = f"${baseUrl}/raw/{line.split('/')[-1]}"
+        if line.startswith("Removal link:"):
+            removal_link = line.split(":", 1)[1]
+
+    # check whether paste matches what we sent
+    client.succeed(f"curl {raw_url} > /tmp/machine-id")
+    client.succeed("diff /tmp/machine-id /etc/machine-id")
+
+    # remove paste and check that it's not available any more
+    client.succeed(f"curl {removal_link}")
+    client.fail(f"curl --fail {raw_url}")
+
+    server.log(server.execute("systemd-analyze security pinnwand | grep '✗'")[1])
+  '';
+}
