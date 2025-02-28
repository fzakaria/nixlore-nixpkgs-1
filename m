From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixosTests.mobilizon: migrate from handleTest to runTest
Date: Fri, 28 Feb 2025 01:55:15 +0000
Message-ID: <385695.patch.52ce39f3dd2e@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/52ce39f3dd2e5c5b8a0081733f50418cfa061cfe
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb9659fa9b63f7eee1666ac2cf78884eb53fecf0)
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/mobilizon.nix | 78 +++++++++++++++++++--------------------
 2 files changed, 39 insertions(+), 41 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3449d0b9357..94b580ee5cc0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,7 +607,7 @@ in {
   misc = handleTest ./misc.nix {};
   misskey = handleTest ./misskey.nix {};
   mjolnir = handleTest ./matrix/mjolnir.nix {};
-  mobilizon = handleTest ./mobilizon.nix {};
+  mobilizon = runTest ./mobilizon.nix;
   mod_perl = handleTest ./mod_perl.nix {};
   molly-brown = handleTest ./molly-brown.nix {};
   mollysocket = handleTest ./mollysocket.nix { };
diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
index c456242e1b31..1a07c5fc2732 100644
--- a/nixos/tests/mobilizon.nix
+++ b/nixos/tests/mobilizon.nix
@@ -1,49 +1,47 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  let
-    certs = import ./common/acme/server/snakeoil-certs.nix;
-    mobilizonDomain = certs.domain;
-    port = 41395;
-  in
+{ lib, ... }:
+let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  mobilizonDomain = certs.domain;
+  port = 41395;
+in
 
-  {
-    name = "mobilizon";
-    meta.maintainers = with lib.maintainers; [
-      minijackson
-      erictapen
-    ];
+{
+  name = "mobilizon";
+  meta.maintainers = with lib.maintainers; [
+    minijackson
+    erictapen
+  ];
 
-    nodes.server =
-      { ... }:
-      {
-        services.mobilizon = {
-          enable = true;
-          settings = {
-            ":mobilizon" = {
-              ":instance" = {
-                name = "Test Mobilizon";
-                hostname = mobilizonDomain;
-              };
-              "Mobilizon.Web.Endpoint".http.port = port;
+  nodes.server =
+    { ... }:
+    {
+      services.mobilizon = {
+        enable = true;
+        settings = {
+          ":mobilizon" = {
+            ":instance" = {
+              name = "Test Mobilizon";
+              hostname = mobilizonDomain;
             };
+            "Mobilizon.Web.Endpoint".http.port = port;
           };
         };
+      };
 
-        security.pki.certificateFiles = [ certs.ca.cert ];
-
-        services.nginx.virtualHosts."${mobilizonDomain}" = {
-          enableACME = lib.mkForce false;
-          sslCertificate = certs.${mobilizonDomain}.cert;
-          sslCertificateKey = certs.${mobilizonDomain}.key;
-        };
+      security.pki.certificateFiles = [ certs.ca.cert ];
 
-        networking.hosts."::1" = [ mobilizonDomain ];
+      services.nginx.virtualHosts."${mobilizonDomain}" = {
+        enableACME = lib.mkForce false;
+        sslCertificate = certs.${mobilizonDomain}.cert;
+        sslCertificateKey = certs.${mobilizonDomain}.key;
       };
 
-    testScript = ''
-      server.wait_for_unit("mobilizon.service")
-      server.wait_for_open_port(${toString port})
-      server.succeed("curl --fail https://${mobilizonDomain}/")
-    '';
-  }
-)
+      networking.hosts."::1" = [ mobilizonDomain ];
+    };
+
+  testScript = ''
+    server.wait_for_unit("mobilizon.service")
+    server.wait_for_open_port(${toString port})
+    server.succeed("curl --fail https://${mobilizonDomain}/")
+  '';
+}
