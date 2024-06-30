From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limesurvey: fix use of services.limesurvey.database.passwordFile
Date: Sun, 30 Jun 2024 09:49:23 +0000
Message-ID: <323551.patch.0b76e1397f5f@nixpkgs.nixlore.dev>
In-Reply-To: <323551@nixpkgs.nixlore.dev>
References: <323551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323551/commits/0b76e1397f5fccce070f317ee1b02ddd5c4d40f8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setting could not be used, the parameter was not interpreted.
---
 .../modules/services/web-apps/limesurvey.nix  | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index f33191419768..b7fb5ffba073 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -45,7 +45,7 @@ let
 
   limesurveyConfig = pkgs.writeText "config.php" ''
     <?php
-      return \array_merge(
+      $config = \array_merge(
         \json_decode('${builtins.toJSON cfg.config}', true),
         [
           'config' => [
@@ -54,6 +54,11 @@ let
           ]
         ]
       );
+      $db_password = \trim(\file_get_contents(\getenv('CREDENTIALS_DIRECTORY') . DIRECTORY_SEPARATOR . 'db_password'));
+      if ($db_password !== "") {
+        $config['components']['db']['password'] = $db_password;
+      }
+      return $config;
     ?>
   '';
 
@@ -290,9 +295,6 @@ in
             };port=${toString cfg.database.port}"
             + optionalString mysqlLocal ";socket=${cfg.database.socket}";
           username = cfg.database.user;
-          password = mkIf (
-            cfg.database.passwordFile != null
-          ) "file_get_contents(\"${toString cfg.database.passwordFile}\");";
           tablePrefix = "limesurvey_";
         };
         assetManager.basePath = "${stateDir}/tmp/assets";
@@ -345,6 +347,8 @@ in
         chown ${user}:${group} "${stateDir}/credentials/encryption_key"
         cp -f "''${CREDENTIALS_DIRECTORY}"/encryption_nonce "${stateDir}/credentials/encryption_nonce"
         chown ${user}:${group} "${stateDir}/credentials/encryption_nonce"
+        cp -f "''${CREDENTIALS_DIRECTORY}"/db_password "${stateDir}/credentials/db_password"
+        chown ${user}:${group} "${stateDir}/credentials/db_password"
       '';
       LoadCredential = [
         "encryption_key:${
@@ -359,6 +363,12 @@ in
           else
             pkgs.writeText "nonce" cfg.encryptionKey
         }"
+        "db_password:${
+          if cfg.database.passwordFile != null then
+            cfg.database.passwordFile
+          else
+            pkgs.writeText "null_db_password" ""
+        }"
       ];
     };
 
@@ -426,20 +436,7 @@ in
         User = user;
         Group = group;
         Type = "oneshot";
-        LoadCredential = [
-          "encryption_key:${
-            if cfg.encryptionKeyFile != null then
-              cfg.encryptionKeyFile
-            else
-              pkgs.writeText "key" cfg.encryptionKey
-          }"
-          "encryption_nonce:${
-            if cfg.encryptionNonceFile != null then
-              cfg.encryptionNonceFile
-            else
-              pkgs.writeText "nonce" cfg.encryptionKey
-          }"
-        ];
+        LoadCredential = config.systemd.services.phpfpm-limesurvey.serviceConfig.LoadCredential;
       };
     };
 
