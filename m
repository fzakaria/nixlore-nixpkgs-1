From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/invoiceplane: expand webserver options
Date: Thu, 27 Feb 2025 12:16:08 +0000
Message-ID: <385537.patch.ffeb5fb6a667@nixpkgs.nixlore.dev>
In-Reply-To: <385537@nixpkgs.nixlore.dev>
References: <385537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385537/commits/ffeb5fb6a6679b20bdaefdad8c08389ab949dc60
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a per-site listenAddresses option.

Plus, give a new webserver option, "none", to disable automatic setup
altogether.
---
 .../modules/services/web-apps/invoiceplane.nix  | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index 8904c41beea7..8972e8fe9802 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -243,6 +243,16 @@ let
           };
         };
 
+        webserver.listenAddresses = mkOption {
+          type = types.listOf types.str;
+          description = ''
+            Listen addresses for the webserver. Equivalent to same option in
+            nginx or caddy configuration.
+          '';
+          default = [ ];
+          example = [ "100.100.100.103" ];
+        };
+
       };
 
     };
@@ -263,11 +273,14 @@ in
           type = types.enum [
             "caddy"
             "nginx"
+            "none"
           ];
           default = "caddy";
           example = "nginx";
           description = ''
-            Which webserver to use for virtual host management.
+            Which webserver to use for virtual host management. Choose `none` to
+            manage it on your own, in which case refer to this module's source
+            code for guidance.
           '';
         };
       };
@@ -402,6 +415,7 @@ in
         virtualHosts = mapAttrs' (
           hostName: cfg:
           (nameValuePair "http://${hostName}" {
+            inherit (cfg.webserver) listenAddresses;
             extraConfig = ''
               root * ${pkg hostName cfg}
               file_server
@@ -418,6 +432,7 @@ in
         virtualHosts = mapAttrs' (
           hostName: cfg:
           (nameValuePair hostName {
+            inherit (cfg.webserver) listenAddresses;
             root = pkg hostName cfg;
             extraConfig = ''
               index index.php index.html index.htm;
