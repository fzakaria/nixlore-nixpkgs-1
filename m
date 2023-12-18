From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Rename autocreate (a no-op) to verify_bucket_exists
Date: Mon, 18 Dec 2023 09:42:55 +0000
Message-ID: <275165.patch.dbc114c35dbc@nixpkgs.nixlore.dev>
In-Reply-To: <275165@nixpkgs.nixlore.dev>
References: <275165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275165/commits/dbc114c35dbc279fcde483da805ca1b6d5f40b60
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C.f. https://github.com/nextcloud/documentation/issues/10436
---
 nixos/modules/services/web-apps/nextcloud.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7f998207c434..ba1e1bbe4675 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -113,7 +113,7 @@ let
         'class' => '\\OC\\Files\\ObjectStore\\S3',
         'arguments' => [
           'bucket' => '${s3.bucket}',
-          'autocreate' => ${boolToString s3.autocreate},
+          'verify_bucket_exists' => ${boolToString s3.verify_bucket_exists},
           'key' => '${s3.key}',
           'secret' => nix_read_secret('${s3.secretFile}'),
           ${optionalString (s3.hostname != null) "'hostname' => '${s3.hostname}',"}
@@ -220,6 +220,7 @@ in {
     (mkRenamedOptionModule
       [ "services" "nextcloud" "config" "trustedProxies" ] [ "services" "nextcloud" "settings" "trusted_proxies" ])
     (mkRenamedOptionModule ["services" "nextcloud" "extraOptions" ] [ "services" "nextcloud" "settings" ])
+    (mkRenamedOptionModule [ "services" "nextcloud" "config" "objectstore" "s3" "autocreate" ] [ "services" "nextcloud" "config" "objectstore" "s3" "verify_bucket_exists" ])
   ];
 
   options.services.nextcloud = {
@@ -483,7 +484,7 @@ in {
               The name of the S3 bucket.
             '';
           };
-          autocreate = mkOption {
+          verify_bucket_exists = mkOption {
             type = types.bool;
             description = lib.mdDoc ''
               Create the objectstore if it does not exist.
