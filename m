From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/headscale: use snake oil certs
Date: Sun, 23 Mar 2025 22:09:12 +0000
Message-ID: <392534.patch.c2c40feb3cc2@nixpkgs.nixlore.dev>
In-Reply-To: <392534@nixpkgs.nixlore.dev>
References: <392534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392534/commits/c2c40feb3cc2268a0ade3813c409aaae83550dcf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/headscale.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index 3ba331b7c3d4..f8752bf96784 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -1,15 +1,7 @@
 import ./make-test-python.nix (
   { pkgs, lib, ... }:
   let
-    tls-cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
-      openssl req \
-        -x509 -newkey rsa:4096 -sha256 -days 365 \
-        -nodes -out cert.pem -keyout key.pem \
-        -subj '/CN=headscale' -addext "subjectAltName=DNS:headscale"
-
-      mkdir -p $out
-      cp key.pem cert.pem $out
-    '';
+    certs = import ./common/acme/server/snakeoil-certs.nix;
   in
   {
     name = "headscale";
@@ -23,8 +15,9 @@ import ./make-test-python.nix (
         headscalePort = 8080;
         stunPort = 3478;
         peer = {
+          networking.hosts."192.168.1.1" = [ certs.domain ];
           services.tailscale.enable = true;
-          security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
+          security.pki.certificateFiles = [ certs.${certs.domain}.cert ];
         };
       in
       {
@@ -37,7 +30,7 @@ import ./make-test-python.nix (
               enable = true;
               port = headscalePort;
               settings = {
-                server_url = "https://headscale";
+                server_url = "https://${certs.domain}";
                 ip_prefixes = [ "100.64.0.0/10" ];
                 derp.server = {
                   enabled = true;
@@ -49,10 +42,10 @@ import ./make-test-python.nix (
             };
             nginx = {
               enable = true;
-              virtualHosts.headscale = {
+              virtualHosts.${certs.domain} = {
                 addSSL = true;
-                sslCertificate = "${tls-cert}/cert.pem";
-                sslCertificateKey = "${tls-cert}/key.pem";
+                sslCertificate = certs.${certs.domain}.cert;
+                sslCertificateKey = certs.${certs.domain}.key;
                 locations."/" = {
                   proxyPass = "http://127.0.0.1:${toString headscalePort}";
                   proxyWebsockets = true;
@@ -81,7 +74,7 @@ import ./make-test-python.nix (
       authkey = headscale.succeed("headscale preauthkeys -u test create --reusable")
 
       # Connect peers
-      up_cmd = f"tailscale up --login-server 'https://headscale' --auth-key {authkey}"
+      up_cmd = f"tailscale up --login-server 'https://${certs.domain}' --auth-key {authkey}"
       peer1.execute(up_cmd)
       peer2.execute(up_cmd)
 
