From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/step-ca: nixfmt + add Python syntax hint
Date: Wed, 19 Feb 2025 09:04:42 +0000
Message-ID: <383282.patch.2281c125855b@nixpkgs.nixlore.dev>
In-Reply-To: <383282@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282/commits/2281c125855b9aa6b29cceebecffb6540725b543
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps when writing & using a editor with tree-sitter support
---
 nixos/tests/step-ca.nix | 133 ++++++++++++++++++++++------------------
 1 file changed, 72 insertions(+), 61 deletions(-)

diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
index 4f2ff71c85e8..d87601ad1cb3 100644
--- a/nixos/tests/step-ca.nix
+++ b/nixos/tests/step-ca.nix
@@ -1,4 +1,5 @@
-import ./make-test-python.nix ({ pkgs, ... }:
+import ./make-test-python.nix (
+  { pkgs, ... }:
   let
     test-certificates = pkgs.runCommandLocal "test-certificates" { } ''
       mkdir -p $out
@@ -10,83 +11,93 @@ import ./make-test-python.nix ({ pkgs, ... }:
   in
   {
     name = "step-ca";
-    nodes =
-      {
-        caserver =
-          { config, pkgs, ... }: {
-            environment.etc.password-file.source = "${test-certificates}/intermediate-password-file";
-            services.step-ca = {
-              enable = true;
-              address = "[::]";
-              port = 8443;
-              openFirewall = true;
-              intermediatePasswordFile = "/etc/${config.environment.etc.password-file.target}";
-              settings = {
-                dnsNames = [ "caserver" ];
-                root = "${test-certificates}/root_ca.crt";
-                crt = "${test-certificates}/intermediate_ca.crt";
-                key = "${test-certificates}/intermediate_ca.key";
-                db = {
-                  type = "badger";
-                  dataSource = "/var/lib/step-ca/db";
-                };
-                authority = {
-                  provisioners = [
-                    {
-                      type = "ACME";
-                      name = "acme";
-                    }
-                  ];
-                };
+    nodes = {
+      caserver =
+        { config, pkgs, ... }:
+        {
+          environment.etc.password-file.source = "${test-certificates}/intermediate-password-file";
+          services.step-ca = {
+            enable = true;
+            address = "[::]";
+            port = 8443;
+            openFirewall = true;
+            intermediatePasswordFile = "/etc/${config.environment.etc.password-file.target}";
+            settings = {
+              dnsNames = [ "caserver" ];
+              root = "${test-certificates}/root_ca.crt";
+              crt = "${test-certificates}/intermediate_ca.crt";
+              key = "${test-certificates}/intermediate_ca.key";
+              db = {
+                type = "badger";
+                dataSource = "/var/lib/step-ca/db";
+              };
+              authority = {
+                provisioners = [
+                  {
+                    type = "ACME";
+                    name = "acme";
+                  }
+                ];
               };
             };
           };
+        };
 
-        caclient =
-          { config, pkgs, ... }: {
-            security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
-            security.acme.defaults.email = "root@example.org";
-            security.acme.acceptTerms = true;
+      caclient =
+        { config, pkgs, ... }:
+        {
+          security.acme.defaults.server = "https://caserver:8443/acme/acme/directory";
+          security.acme.defaults.email = "root@example.org";
+          security.acme.acceptTerms = true;
 
-            security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+          security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
 
-            networking.firewall.allowedTCPPorts = [ 80 443 ];
+          networking.firewall.allowedTCPPorts = [
+            80
+            443
+          ];
 
-            services.nginx = {
-              enable = true;
-              virtualHosts = {
-                "caclient" = {
-                  forceSSL = true;
-                  enableACME = true;
-                };
+          services.nginx = {
+            enable = true;
+            virtualHosts = {
+              "caclient" = {
+                forceSSL = true;
+                enableACME = true;
               };
             };
           };
+        };
 
-        caclientcaddy =
-          { config, pkgs, ... }: {
-            security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+      caclientcaddy =
+        { config, pkgs, ... }:
+        {
+          security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
 
-            networking.firewall.allowedTCPPorts = [ 80 443 ];
+          networking.firewall.allowedTCPPorts = [
+            80
+            443
+          ];
 
-            services.caddy = {
-              enable = true;
-              virtualHosts."caclientcaddy".extraConfig = ''
-                respond "Welcome to Caddy!"
+          services.caddy = {
+            enable = true;
+            virtualHosts."caclientcaddy".extraConfig = ''
+              respond "Welcome to Caddy!"
 
-                tls caddy@example.org {
-                  ca https://caserver:8443/acme/acme/directory
-                }
-              '';
-            };
+              tls caddy@example.org {
+                ca https://caserver:8443/acme/acme/directory
+              }
+            '';
           };
+        };
 
-        catester = { config, pkgs, ... }: {
+      catester =
+        { config, pkgs, ... }:
+        {
           security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
         };
-      };
+    };
 
-    testScript =
+    testScript = # python
       ''
         catester.start()
         caserver.wait_for_unit("step-ca.service")
@@ -96,10 +107,10 @@ import ./make-test-python.nix ({ pkgs, ... }:
         catester.succeed("curl https://caclient/ | grep \"Welcome to nginx!\"")
 
         caclientcaddy.wait_for_unit("caddy.service")
-
         # It's hard to know when caddy has finished the ACME
         # dance with step-ca, so we keep trying to curl
         # until succeess.
         catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
       '';
-  })
+  }
+)
