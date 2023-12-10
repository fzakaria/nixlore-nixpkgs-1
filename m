From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keycloak: use systemd LoadCredential to read the admin password from file
Date: Sun, 10 Dec 2023 15:31:26 +0000
Message-ID: <273371.patch.0357b4df8659@nixpkgs.nixlore.dev>
In-Reply-To: <273371@nixpkgs.nixlore.dev>
References: <273371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273371/commits/0357b4df865986f00bcfcfb2a10d55da10725939
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides the adminPasswordFile option that lets
systemd read the admin password from a file as
described in
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Credentials.
---
 nixos/modules/services/web-apps/keycloak.nix | 21 +++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 5d429675bafc..f6de9fe7a2eb 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -254,7 +254,17 @@ in
         description = ''
           Initial password set for the `admin`
           user. The password is not stored safely and should be changed
-          immediately in the admin panel.
+          immediately in the admin panel. Is ignored if [](#opt-services.keycloak.adminPasswordFile)
+          is set.
+        '';
+      };
+
+      adminPasswordFile = mkOption {
+        type = nullOr path;
+        example = "/run/keys/kc_admin_password";
+        default = null;
+        description = ''
+          The full path to a file that contains the admin password.
         '';
       };
 
@@ -640,7 +650,8 @@ in
                 ++ optionals (cfg.sslCertificate != null && cfg.sslCertificateKey != null) [
                   "ssl_cert:${cfg.sslCertificate}"
                   "ssl_key:${cfg.sslCertificateKey}"
-                ];
+                ] ++ lib.optional (cfg.adminPasswordFile != null)
+                  "admin_password:${cfg.adminPasswordFile}";
               User = "keycloak";
               Group = "keycloak";
               DynamicUser = true;
@@ -673,7 +684,11 @@ in
               cp $CREDENTIALS_DIRECTORY/ssl_{cert,key} /run/keycloak/ssl/
             '' + ''
               export KEYCLOAK_ADMIN=admin
-              export KEYCLOAK_ADMIN_PASSWORD=${escapeShellArg cfg.initialAdminPassword}
+              export KEYCLOAK_ADMIN_PASSWORD=${
+                if (cfg.adminPasswordFile == null)
+                then (escapeShellArg cfg.initialAdminPassword)
+                else "$(cat $CREDENTIALS_DIRECTORY/admin_password)"
+              }
               kc.sh --verbose start --optimized
             '';
           };
