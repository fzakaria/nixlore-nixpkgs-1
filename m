From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/53] nixos/services.nix-store-gcs-proxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:41 +0000
Message-ID: <361256.patch.4846e224accf@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/4846e224accf187ade717b5bb8b15e414780bd5e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/nix-store-gcs-proxy.nix        | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/nix-store-gcs-proxy.nix b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
index 828f4d5c244d..5945688df5fe 100644
--- a/nixos/modules/services/networking/nix-store-gcs-proxy.nix
+++ b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
@@ -4,28 +4,25 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   opts =
     { name, config, ... }:
     {
       options = {
-        enable = mkOption {
+        enable = lib.mkOption {
           default = true;
-          type = types.bool;
+          type = lib.types.bool;
           example = true;
           description = "Whether to enable proxy for this bucket";
         };
-        bucketName = mkOption {
-          type = types.str;
+        bucketName = lib.mkOption {
+          type = lib.types.str;
           default = name;
           example = "my-bucket-name";
           description = "Name of Google storage bucket";
         };
-        address = mkOption {
-          type = types.str;
+        address = lib.mkOption {
+          type = lib.types.str;
           example = "localhost:3000";
           description = "The address of the proxy.";
         };
@@ -35,8 +32,8 @@ let
   mapProxies = function: lib.mkMerge (lib.mapAttrsToList function enabledProxies);
 in
 {
-  options.services.nix-store-gcs-proxy = mkOption {
-    type = types.attrsOf (types.submodule opts);
+  options.services.nix-store-gcs-proxy = lib.mkOption {
+    type = lib.types.attrsOf (lib.types.submodule opts);
     default = { };
     description = ''
       An attribute set describing an HTTP to GCS proxy that allows us to use GCS
@@ -80,5 +77,5 @@ in
     }
   );
 
-  meta.maintainers = [ maintainers.mrkkrp ];
+  meta.maintainers = [ lib.maintainers.mrkkrp ];
 }
