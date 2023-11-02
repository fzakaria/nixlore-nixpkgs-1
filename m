From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nixos/tests/xandikos: fix build
Date: Thu, 02 Nov 2023 07:59:05 +0000
Message-ID: <264967.patch.fce540758062@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/fce540758062e91aa860e5ba0a3299de2ff90d1d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Underscores in hostnames are invalid and rejected by `systemd-resolved`.
---
 nixos/tests/xandikos.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/xandikos.nix b/nixos/tests/xandikos.nix
index 69d78ee21e76..698b422677d0 100644
--- a/nixos/tests/xandikos.nix
+++ b/nixos/tests/xandikos.nix
@@ -7,12 +7,12 @@ import ./make-test-python.nix (
       meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
       nodes = {
-        xandikos_client = {};
-        xandikos_default = {
+        xandikos-client = {};
+        xandikos-default = {
           networking.firewall.allowedTCPPorts = [ 8080 ];
           services.xandikos.enable = true;
         };
-        xandikos_proxy = {
+        xandikos-proxy = {
           networking.firewall.allowedTCPPorts = [ 80 8080 ];
           services.xandikos.enable = true;
           services.xandikos.address = "localhost";
@@ -47,7 +47,7 @@ import ./make-test-python.nix (
                 "curl -s --fail --location http://localhost:8080/ | grep -i Xandikos"
             )
             xandikos_client.wait_for_unit("network.target")
-            xandikos_client.fail("curl --fail http://xandikos_default:8080/")
+            xandikos_client.fail("curl --fail http://xandikos-default:8080/")
 
         with subtest("Xandikos proxy"):
             xandikos_proxy.wait_for_unit("multi-user.target")
@@ -58,12 +58,12 @@ import ./make-test-python.nix (
                 "curl -s --fail --location http://localhost:8080/ | grep -i Xandikos"
             )
             xandikos_client.wait_for_unit("network.target")
-            xandikos_client.fail("curl --fail http://xandikos_proxy:8080/")
+            xandikos_client.fail("curl --fail http://xandikos-proxy:8080/")
             xandikos_client.succeed(
-                "curl -s --fail -u xandikos:snakeOilPassword -H 'Host: xandikos.local' http://xandikos_proxy/xandikos/ | grep -i Xandikos"
+                "curl -s --fail -u xandikos:snakeOilPassword -H 'Host: xandikos.local' http://xandikos-proxy/xandikos/ | grep -i Xandikos"
             )
             xandikos_client.succeed(
-                "curl -s --fail -u xandikos:snakeOilPassword -H 'Host: xandikos.local' http://xandikos_proxy/xandikos/user/ | grep -i Xandikos"
+                "curl -s --fail -u xandikos:snakeOilPassword -H 'Host: xandikos.local' http://xandikos-proxy/xandikos/user/ | grep -i Xandikos"
             )
       '';
     }
