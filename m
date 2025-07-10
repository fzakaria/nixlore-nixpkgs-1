From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.stunnel: handleTest -> runTest
Date: Thu, 10 Jul 2025 14:56:50 +0000
Message-ID: <424071.patch.c49b710acc86@nixpkgs.nixlore.dev>
In-Reply-To: <424071@nixpkgs.nixlore.dev>
References: <424071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424071/commits/c49b710acc86baa15ab0b48f7739fdccf20e4749
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/stunnel.nix   | 29 +++++++++++++----------------
 2 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5beb6b265e4d..e8efb0e8e077 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1319,7 +1319,7 @@ in
   stratis = handleTest ./stratis { };
   strongswan-swanctl = runTest ./strongswan-swanctl.nix;
   stub-ld = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stub-ld.nix { };
-  stunnel = handleTest ./stunnel.nix { };
+  stunnel = import ./stunnel.nix { inherit runTest; };
   sudo = runTest ./sudo.nix;
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
index 0d817ccf7fb5..4bc3c7aff908 100644
--- a/nixos/tests/stunnel.nix
+++ b/nixos/tests/stunnel.nix
@@ -1,11 +1,4 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
+{ runTest }:
 
 let
   stunnelCommon = {
@@ -20,7 +13,12 @@ let
     };
   };
   makeCert =
-    { config, pkgs, ... }:
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
     {
       systemd.services.create-test-cert = {
         wantedBy = [ "sysinit.target" ];
@@ -32,14 +30,14 @@ let
         unitConfig.DefaultDependencies = false;
         serviceConfig.Type = "oneshot";
         script = ''
-          ${pkgs.openssl}/bin/openssl req -batch -x509 -newkey rsa -nodes -out /test-cert.pem -keyout /test-key.pem -subj /CN=${config.networking.hostName}
+          ${lib.getExe pkgs.openssl} req -batch -x509 -newkey rsa -nodes -out /test-cert.pem -keyout /test-key.pem -subj /CN=${config.networking.hostName}
           ( umask 077; cat /test-key.pem /test-cert.pem > /test-key-and-cert.pem )
           chown stunnel /test-key.pem /test-key-and-cert.pem
         '';
       };
     };
   serverCommon =
-    { pkgs, ... }:
+    { lib, pkgs, ... }:
     {
       networking.firewall.allowedTCPPorts = [ 443 ];
       services.stunnel.servers.https = {
@@ -51,7 +49,7 @@ let
         wantedBy = [ "multi-user.target" ];
         script = ''
           cd /etc/webroot
-          ${pkgs.python3}/bin/python -m http.server 80
+          ${lib.getExe' pkgs.python3 "python"} -m http.server 80
         '';
       };
     };
@@ -61,10 +59,9 @@ let
     server_cert = ${src}.succeed("cat /test-cert.pem")
     ${dest}.succeed("echo %s > ${filename}" % quote(server_cert))
   '';
-
 in
 {
-  basicServer = makeTest {
+  basicServer = runTest {
     name = "basicServer";
 
     nodes = {
@@ -92,7 +89,7 @@ in
     '';
   };
 
-  serverAndClient = makeTest {
+  serverAndClient = runTest {
     name = "serverAndClient";
 
     nodes = {
@@ -150,7 +147,7 @@ in
     '';
   };
 
-  mutualAuth = makeTest {
+  mutualAuth = runTest {
     name = "mutualAuth";
 
     nodes = rec {
