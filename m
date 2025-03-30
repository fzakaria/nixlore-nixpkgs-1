From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.nginx-status-page: migrate to runTest
Date: Sun, 30 Mar 2025 12:13:48 +0000
Message-ID: <394588.patch.7877fe436824@nixpkgs.nixlore.dev>
In-Reply-To: <394588@nixpkgs.nixlore.dev>
References: <394588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394588/commits/7877fe436824136e8456381efa85798ee9616c10
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix         |   2 +-
 nixos/tests/nginx-status-page.nix | 134 +++++++++++++++---------------
 2 files changed, 67 insertions(+), 69 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 762877861f15..d03bda5cd2c9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -811,7 +811,7 @@ in {
   nginx-pubhtml = runTest ./nginx-pubhtml.nix;
   nginx-redirectcode = runTest ./nginx-redirectcode.nix;
   nginx-sso = runTest ./nginx-sso.nix;
-  nginx-status-page = handleTest ./nginx-status-page.nix {};
+  nginx-status-page = runTest ./nginx-status-page.nix;
   nginx-tmpdir = handleTest ./nginx-tmpdir.nix {};
   nginx-unix-socket = handleTest ./nginx-unix-socket.nix {};
   nginx-variants = handleTest ./nginx-variants.nix {};
diff --git a/nixos/tests/nginx-status-page.nix b/nixos/tests/nginx-status-page.nix
index 2007db205f07..312cfadfd4a8 100644
--- a/nixos/tests/nginx-status-page.nix
+++ b/nixos/tests/nginx-status-page.nix
@@ -1,81 +1,79 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "nginx-status-page";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ h7x4 ];
-    };
-
-    nodes = {
-      webserver =
-        { ... }:
-        {
-          virtualisation.vlans = [ 1 ];
-
-          networking = {
-            useNetworkd = true;
-            useDHCP = false;
-            firewall.enable = false;
-          };
-
-          systemd.network.networks."01-eth1" = {
-            name = "eth1";
-            networkConfig.Address = "10.0.0.1/24";
-          };
-
-          services.nginx = {
-            enable = true;
-            statusPage = true;
-            virtualHosts."localhost".locations."/index.html".return = "200 'hello world\n'";
-          };
-
-          environment.systemPackages = with pkgs; [ curl ];
+{ pkgs, ... }:
+{
+  name = "nginx-status-page";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ h7x4 ];
+  };
+
+  nodes = {
+    webserver =
+      { ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.enable = false;
         };
 
-      client =
-        { ... }:
-        {
-          virtualisation.vlans = [ 1 ];
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.1/24";
+        };
+
+        services.nginx = {
+          enable = true;
+          statusPage = true;
+          virtualHosts."localhost".locations."/index.html".return = "200 'hello world\n'";
+        };
 
-          networking = {
-            useNetworkd = true;
-            useDHCP = false;
-            firewall.enable = false;
-          };
+        environment.systemPackages = with pkgs; [ curl ];
+      };
 
-          systemd.network.networks."01-eth1" = {
-            name = "eth1";
-            networkConfig.Address = "10.0.0.2/24";
-          };
+    client =
+      { ... }:
+      {
+        virtualisation.vlans = [ 1 ];
 
-          environment.systemPackages = with pkgs; [ curl ];
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.enable = false;
         };
-    };
 
-    testScript =
-      { nodes, ... }:
-      ''
-        start_all()
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.2/24";
+        };
+
+        environment.systemPackages = with pkgs; [ curl ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
 
-        webserver.wait_for_unit("nginx")
-        webserver.wait_for_open_port(80)
+      webserver.wait_for_unit("nginx")
+      webserver.wait_for_open_port(80)
 
-        def expect_http_code(node, code, url):
-            http_code = node.succeed(f"curl -w '%{{http_code}}' '{url}'")
-            assert http_code.split("\n")[-1].strip() == code, \
-              f"expected {code} but got following response:\n{http_code}"
+      def expect_http_code(node, code, url):
+          http_code = node.succeed(f"curl -w '%{{http_code}}' '{url}'")
+          assert http_code.split("\n")[-1].strip() == code, \
+            f"expected {code} but got following response:\n{http_code}"
 
-        with subtest("localhost can access status page"):
-            expect_http_code(webserver, "200", "http://localhost/nginx_status")
+      with subtest("localhost can access status page"):
+          expect_http_code(webserver, "200", "http://localhost/nginx_status")
 
-        with subtest("localhost can access other page"):
-            expect_http_code(webserver, "200", "http://localhost/index.html")
+      with subtest("localhost can access other page"):
+          expect_http_code(webserver, "200", "http://localhost/index.html")
 
-        with subtest("client can not access status page"):
-            expect_http_code(client, "403", "http://10.0.0.1/nginx_status")
+      with subtest("client can not access status page"):
+          expect_http_code(client, "403", "http://10.0.0.1/nginx_status")
 
-        with subtest("client can access other page"):
-            expect_http_code(client, "200", "http://10.0.0.1/index.html")
-      '';
-  }
-)
+      with subtest("client can access other page"):
+          expect_http_code(client, "200", "http://10.0.0.1/index.html")
+    '';
+}
