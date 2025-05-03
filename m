From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/ntpd-rs: tests: Configure server observability endpoint on globally listening address
Date: Sat, 03 May 2025 12:07:47 +0000
Message-ID: <403903.patch.baf5e10d29ea@nixpkgs.nixlore.dev>
In-Reply-To: <403903@nixpkgs.nixlore.dev>
References: <403903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403903/commits/baf5e10d29ea84df6adeb951a129981c00026016
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how it would be configured for a real-world Prometheus deployment
---
 nixos/tests/ntpd-rs.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/ntpd-rs.nix b/nixos/tests/ntpd-rs.nix
index 665708e76765..1a85e75916e6 100644
--- a/nixos/tests/ntpd-rs.nix
+++ b/nixos/tests/ntpd-rs.nix
@@ -11,7 +11,7 @@ import ./make-test-python.nix (
       client = {
         services.ntpd-rs = {
           enable = true;
-          metrics.enable = true;
+          metrics.enable = false;
           useNetworkingTimeServers = false;
           settings = {
             source = [
@@ -27,11 +27,22 @@ import ./make-test-python.nix (
         };
       };
       server = {
-        networking.firewall.allowedUDPPorts = [ 123 ];
+        networking.firewall = {
+          allowedTCPPorts = [
+            9975
+          ];
+          allowedUDPPorts = [
+            123
+          ];
+        };
+
         services.ntpd-rs = {
           enable = true;
           metrics.enable = true;
           settings = {
+            observability = {
+              metrics-exporter-listen = "[::]:9975";
+            };
             server = [
               { listen = "[::]:123"; }
             ];
@@ -48,8 +59,13 @@ import ./make-test-python.nix (
         for machine in (server, client):
           machine.wait_for_unit('multi-user.target')
           machine.succeed('systemctl is-active ntpd-rs.service')
-          machine.succeed('systemctl is-active ntpd-rs-metrics.service')
-          machine.succeed('curl http://localhost:9975/metrics | grep ntp_uptime_seconds')
+
+        client.fail('systemctl is-active ntpd-rs-metrics.service')
+        server.succeed('systemctl is-active ntpd-rs-metrics.service')
+
+        server.wait_for_open_port(9975)
+        client.succeed('curl http://server:9975/metrics | grep ntp_uptime_seconds')
+        server.fail('curl --fail --connect-timeout 2 http://client:9975/metrics | grep ntp_uptime_seconds')
 
         client.succeed("ntp-ctl status | grep server:123")
         server.succeed("ntp-ctl status | grep '\[::\]:123'")
