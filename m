From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gerrit: Migrate to runTest
Date: Sat, 05 Apr 2025 07:14:18 +0000
Message-ID: <396222.patch.9ef0e4580e98@nixpkgs.nixlore.dev>
In-Reply-To: <396222@nixpkgs.nixlore.dev>
References: <396222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396222/commits/9ef0e4580e9861371ac2e54139a94c795c7c0b45
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/gerrit.nix    | 106 +++++++++++++++++++-------------------
 2 files changed, 53 insertions(+), 55 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b932dd0f6cf0..949ea241c925 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -511,7 +511,7 @@ in
   gemstash = handleTest ./gemstash.nix { };
   geoclue2 = runTest ./geoclue2.nix;
   geoserver = runTest ./geoserver.nix;
-  gerrit = handleTest ./gerrit.nix { };
+  gerrit = runTest ./gerrit.nix;
   geth = handleTest ./geth.nix { };
   ghostunnel = handleTest ./ghostunnel.nix { };
   gitdaemon = handleTest ./gitdaemon.nix { };
diff --git a/nixos/tests/gerrit.nix b/nixos/tests/gerrit.nix
index 86e4cf90ed73..901187a6c5a5 100644
--- a/nixos/tests/gerrit.nix
+++ b/nixos/tests/gerrit.nix
@@ -1,57 +1,55 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-
-  {
-    name = "gerrit";
-
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [
-        flokli
-        zimbatm
-      ];
-    };
-
-    nodes = {
-      server =
-        { config, pkgs, ... }:
-        {
-          networking.firewall.allowedTCPPorts = [
-            80
-            2222
+{ pkgs, ... }:
+
+{
+  name = "gerrit";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      flokli
+      zimbatm
+    ];
+  };
+
+  nodes = {
+    server =
+      { config, pkgs, ... }:
+      {
+        networking.firewall.allowedTCPPorts = [
+          80
+          2222
+        ];
+
+        services.gerrit = {
+          enable = true;
+          serverId = "aa76c84b-50b0-4711-a0a0-1ee30e45bbd0";
+          listenAddress = "[::]:80";
+          jvmHeapLimit = "1g";
+
+          builtinPlugins = [
+            "hooks"
+            "webhooks"
           ];
-
-          services.gerrit = {
-            enable = true;
-            serverId = "aa76c84b-50b0-4711-a0a0-1ee30e45bbd0";
-            listenAddress = "[::]:80";
-            jvmHeapLimit = "1g";
-
-            builtinPlugins = [
-              "hooks"
-              "webhooks"
-            ];
-            settings = {
-              gerrit.canonicalWebUrl = "http://server";
-              sshd.listenAddress = "[::]:2222";
-              sshd.advertisedAddress = "[::]:2222";
-            };
+          settings = {
+            gerrit.canonicalWebUrl = "http://server";
+            sshd.listenAddress = "[::]:2222";
+            sshd.advertisedAddress = "[::]:2222";
           };
         };
-
-      client =
-        { ... }:
-        {
-        };
-    };
-
-    testScript = ''
-      start_all()
-      server.wait_for_unit("gerrit.service")
-      server.wait_for_open_port(80)
-      client.succeed("curl http://server")
-
-      server.wait_for_open_port(2222)
-      client.succeed("nc -z server 2222")
-    '';
-  }
-)
+      };
+
+    client =
+      { ... }:
+      {
+      };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("gerrit.service")
+    server.wait_for_open_port(80)
+    client.succeed("curl http://server")
+
+    server.wait_for_open_port(2222)
+    client.succeed("nc -z server 2222")
+  '';
+}
