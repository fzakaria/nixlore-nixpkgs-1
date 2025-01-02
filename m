From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/automx2: support multiple domains
Date: Thu, 02 Jan 2025 00:16:36 +0000
Message-ID: <370074.patch.b55a4d965730@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/b55a4d965730729bb531616de4d5961dd44ebe64
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing approach only allowed to configure a
single domain, while the upstream project itself
supports multiple ones.

By changing the option `domain` from a string to
the option `domains` being a list and then
configuring the nginx virtualHosts accordingly,
multi-domain support works now as expected.
---
 nixos/modules/services/mail/automx2.nix | 48 +++++++++++++++----------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 2cfb5f491341..90a235815bf8 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -19,11 +19,14 @@ in
         "automx2"
       ] { };
 
-      domain = lib.mkOption {
-        type = lib.types.str;
-        example = "example.com";
+      domains = lib.mkOption {
+        type = lib.types.nonEmptyListOf lib.types.str;
+        example = [
+          "example.org"
+          "example.com"
+        ];
         description = ''
-          E-Mail-Domain for which mail client autoconfig/autoconfigure should be set up.
+          E-Mail-Domains for which mail client autoconfig/autoconfigure should be set up.
           The `autoconfig` and `autodiscover` subdomains are automatically prepended and set up with ACME.
           The names of those domains are hardcoded in the mail clients and are not configurable.
         '';
@@ -48,21 +51,24 @@ in
   config = lib.mkIf cfg.enable {
     services.nginx = {
       enable = true;
-      virtualHosts = {
-        "autoconfig.${cfg.domain}" = {
-          enableACME = true;
-          forceSSL = true;
-          serverAliases = [ "autodiscover.${cfg.domain}" ];
-          locations = {
-            "/".proxyPass = "http://127.0.0.1:${toString cfg.port}/";
-            "/initdb".extraConfig = ''
-              # Limit access to clients connecting from localhost
-              allow 127.0.0.1;
-              deny all;
-            '';
+      virtualHosts = builtins.listToAttrs (
+        map (domain: {
+          name = "autoconfig.${domain}";
+          value = {
+            enableACME = true;
+            forceSSL = true;
+            serverAliases = [ "autodiscover.${domain}" ];
+            locations = {
+              "/".proxyPass = "http://127.0.0.1:${toString cfg.port}/";
+              "/initdb".extraConfig = ''
+                # Limit access to clients connecting from localhost
+                allow 127.0.0.1;
+                deny all;
+              '';
+            };
           };
-        };
-      };
+        }) cfg.domains
+      );
     };
 
     systemd.services.automx2 = {
@@ -105,4 +111,10 @@ in
       };
     };
   };
+
+  imports = [
+    (lib.mkChangedOptionModule [ "services" "automx2" "domain" ] [ "services" "automx2" "domains" ]
+      (config: [ config.services.automx2.domain ])
+    )
+  ];
 }
