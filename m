From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add extraSecrets option
Date: Fri, 28 Mar 2025 23:08:54 +0000
Message-ID: <394136.patch.e2cd70256a7b@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136/commits/e2cd70256a7b9ba2eefe0739847571545c0fa098
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses existing `nix_read_secret` and LoadCredential to read contents of a
file into an entry in `config.php`
---
 nixos/modules/services/web-apps/nextcloud.nix | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index dcee09968bc1..b70200f8bab0 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -125,7 +125,8 @@ let
     ++ (lib.optional (
       cfg.config.objectstore.s3.sseCKeyFile != null
     ) "s3_sse_c_key:${cfg.config.objectstore.s3.sseCKeyFile}")
-    ++ (lib.optional (cfg.secretFile != null) "secret_file:${cfg.secretFile}");
+    ++ (lib.optional (cfg.secretFile != null) "secret_file:${cfg.secretFile}")
+    ++ (lib.mapAttrsToList (credential: file: "${credential}:${file}") cfg.extraSecrets);
 
   requiresRuntimeSystemdCredentials = (lib.length runtimeSystemdCredentials) != 0;
 
@@ -292,6 +293,13 @@ let
         ) "'dbtableprefix' => '${toString c.dbtableprefix}',"}
         ${lib.optionalString (c.dbpassFile != null) "'dbpassword' => nix_read_secret('dbpass'),"}
         'dbtype' => '${c.dbtype}',
+        ${lib.optionalString (cfg.extraSecrets != { })
+          "${
+            lib.concatStringsSep "\n," (
+              lib.mapAttrsToList (name: credential: "'${name}' => nix_read_secret('${name}')") cfg.extraSecrets
+            )
+          },"
+        }
         ${objectstoreConfig}
       ];
 
@@ -383,6 +391,19 @@ in
       '';
       example = "/mnt/nextcloud-file";
     };
+    extraSecrets = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Extra secret files to read into entries in `config.ini`.
+        This uses `nix_read_secret` and LoadCredential to read the contents of the file into the entry in `config.php`.
+      '';
+      example = lib.literalExpression ''
+        {
+          oidc_login_client_secret = "/run/secrets/nextcloud_oidc_secret";
+        }
+      '';
+    };
     extraApps = lib.mkOption {
       type = lib.types.attrsOf lib.types.package;
       default = { };
