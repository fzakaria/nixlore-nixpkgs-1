From: "plustik" <plustik@tecks.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tt-rss: add email.passwordFile option
Date: Sun, 11 Aug 2024 21:59:46 +0000
Message-ID: <333995.patch.42ef6c267d44@nixpkgs.nixlore.dev>
In-Reply-To: <333995@nixpkgs.nixlore.dev>
References: <333995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333995/commits/42ef6c267d443f7519a0e891b897edbdccd2fb73
X-GitHub-Login: plustik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the SMTP password used by TTRSS needed to be specified clearly
resulting in the password being stored in the nix store unencrypted.
This change enables the usage of alternative password distribution
methods like agenix.
The new option services.tt-rss.email.passwordFile is implemented in the
same way as services.tt-rss.database.passwordFile.
---
 nixos/modules/services/web-apps/tt-rss.nix | 32 ++++++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 9826febb3c66..78f8ed10ab9a 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -18,7 +18,7 @@ let
   pgsqlLocal = cfg.database.createLocally && cfg.database.type == "pgsql";
 
   tt-rss-config = let
-    password =
+    dbPassword =
       if (cfg.database.password != null) then
         "'${(escape ["'" "\\"] cfg.database.password)}'"
       else if (cfg.database.passwordFile != null) then
@@ -26,6 +26,14 @@ let
       else
         null
       ;
+    smtpPassword =
+      if (cfg.email.password != null) then
+        "'${(escape ["'" "\\"] cfg.email.password)}'"
+      else if (cfg.email.passwordFile != null) then
+        "file_get_contents('${cfg.email.passwordFile}')"
+      else
+        null
+      ;
   in pkgs.writeText "config.php" ''
     <?php
       putenv('TTRSS_PHP_EXECUTABLE=${phpPackage}/bin/php');
@@ -42,7 +50,7 @@ let
       putenv('TTRSS_DB_HOST=${optionalString (cfg.database.host != null) cfg.database.host}');
       putenv('TTRSS_DB_USER=${cfg.database.user}');
       putenv('TTRSS_DB_NAME=${cfg.database.name}');
-      putenv('TTRSS_DB_PASS=' ${optionalString (password != null) ". ${password}"});
+      putenv('TTRSS_DB_PASS=' ${optionalString (dbPassword != null) ". ${dbPassword}"});
       putenv('TTRSS_DB_PORT=${toString dbPort}');
 
       putenv('TTRSS_AUTH_AUTO_CREATE=${boolToString cfg.auth.autoCreate}');
@@ -89,7 +97,7 @@ let
 
       putenv('TTRSS_SMTP_SERVER=${cfg.email.server}');
       putenv('TTRSS_SMTP_LOGIN=${cfg.email.login}');
-      putenv('TTRSS_SMTP_PASSWORD=${escape ["'" "\\"] cfg.email.password}');
+      putenv('TTRSS_SMTP_PASSWORD=${optionalString (smtpPassword != null) ". ${smtpPassword}"}');
       putenv('TTRSS_SMTP_SECURE=${cfg.email.security}');
 
       putenv('TTRSS_SMTP_FROM_NAME=${escape ["'" "\\"] cfg.email.fromName}');
@@ -336,8 +344,16 @@ let
         };
 
         password = mkOption {
-          type = types.str;
-          default = "";
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            SMTP authentication password used when sending outgoing mail.
+          '';
+        };
+
+        passwordFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
           description = ''
             SMTP authentication password used when sending outgoing mail.
           '';
@@ -538,7 +554,11 @@ let
     assertions = [
       {
         assertion = cfg.database.password != null -> cfg.database.passwordFile == null;
-        message = "Cannot set both password and passwordFile";
+        message = "Cannot set both database password and passwordFile";
+      }
+      {
+        assertion = cfg.email.password == null || cfg.email.passwordFile == null;
+        message = "Cannot set both email password and passwordFile";
       }
       {
         assertion = cfg.database.createLocally -> cfg.database.name == cfg.user && cfg.database.user == cfg.user;
