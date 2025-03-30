From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.nginx-unix-socket: migrate to runTest
Date: Sun, 30 Mar 2025 16:02:33 +0000
Message-ID: <394652.patch.89e464c751eb@nixpkgs.nixlore.dev>
In-Reply-To: <394652@nixpkgs.nixlore.dev>
References: <394652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394652/commits/89e464c751ebf3d068677ed50a5cac7b0d165dec
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix         |  2 +-
 nixos/tests/nginx-unix-socket.nix | 50 +++++++++++++++----------------
 2 files changed, 25 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e9f6f0f9585e..dd5991a365d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -813,7 +813,7 @@ in {
   nginx-sso = runTest ./nginx-sso.nix;
   nginx-status-page = runTest ./nginx-status-page.nix;
   nginx-tmpdir = runTest ./nginx-tmpdir.nix;
-  nginx-unix-socket = handleTest ./nginx-unix-socket.nix {};
+  nginx-unix-socket = runTest ./nginx-unix-socket.nix;
   nginx-variants = handleTest ./nginx-variants.nix {};
   nifi = runTestOn ["x86_64-linux"] ./web-apps/nifi.nix;
   nitter = handleTest ./nitter.nix {};
diff --git a/nixos/tests/nginx-unix-socket.nix b/nixos/tests/nginx-unix-socket.nix
index 020a1a7cd97a..19d9377868ef 100644
--- a/nixos/tests/nginx-unix-socket.nix
+++ b/nixos/tests/nginx-unix-socket.nix
@@ -1,31 +1,29 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  let
-    nginxSocketPath = "/var/run/nginx/test.sock";
-  in
-  {
-    name = "nginx-unix-socket";
+{ ... }:
+let
+  nginxSocketPath = "/var/run/nginx/test.sock";
+in
+{
+  name = "nginx-unix-socket";
 
-    nodes = {
-      webserver =
-        { pkgs, lib, ... }:
-        {
-          services.nginx = {
-            enable = true;
-            virtualHosts.localhost = {
-              serverName = "localhost";
-              listen = [ { addr = "unix:${nginxSocketPath}"; } ];
-              locations."/test".return = "200 'foo'";
-            };
+  nodes = {
+    webserver =
+      { pkgs, lib, ... }:
+      {
+        services.nginx = {
+          enable = true;
+          virtualHosts.localhost = {
+            serverName = "localhost";
+            listen = [ { addr = "unix:${nginxSocketPath}"; } ];
+            locations."/test".return = "200 'foo'";
           };
         };
-    };
+      };
+  };
 
-    testScript = ''
-      webserver.wait_for_unit("nginx")
-      webserver.wait_for_open_unix_socket("${nginxSocketPath}")
+  testScript = ''
+    webserver.wait_for_unit("nginx")
+    webserver.wait_for_open_unix_socket("${nginxSocketPath}")
 
-      webserver.succeed("curl --fail --silent --unix-socket '${nginxSocketPath}' http://localhost/test | grep '^foo$'")
-    '';
-  }
-)
+    webserver.succeed("curl --fail --silent --unix-socket '${nginxSocketPath}' http://localhost/test | grep '^foo$'")
+  '';
+}
