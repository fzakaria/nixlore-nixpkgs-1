From: =?utf-8?b?4py/IGNvcmV5ICh0aGV5L3RoZW0p?= <c@rey.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/authelia: add `notifierSmtpPasswordFile`
Date: Thu, 12 Jun 2025 20:21:23 +0000
Message-ID: <416242.patch.aad39fa69582@nixpkgs.nixlore.dev>
In-Reply-To: <416242@nixpkgs.nixlore.dev>
References: <416242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416242/commits/aad39fa695825b434b911b5f652b088a2315af2d
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is referenced here: https://www.authelia.com/configuration/methods/secrets/
---
 nixos/modules/services/security/authelia.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index cd5273bd2163..e755159285bb 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -74,6 +74,14 @@ let
                 '';
               };
 
+              notifierSmtpPasswordFile = mkOption {
+                type = types.nullOr types.path;
+                default = null;
+                description = ''
+                  Path to your SMTP password file used to authenticate with the SMTP server.
+                '';
+              };
+
               oidcIssuerPrivateKeyFile = mkOption {
                 type = types.nullOr types.path;
                 default = null;
@@ -372,6 +380,7 @@ in
               AUTHELIA_STORAGE_ENCRYPTION_KEY_FILE = instance.secrets.storageEncryptionKeyFile;
               AUTHELIA_SESSION_SECRET_FILE = instance.secrets.sessionSecretFile;
               AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE = instance.secrets.oidcHmacSecretFile;
+              AUTHELIA_NOTIFIER_SMTP_PASSWORD_FILE = instance.secrets.notifierSmtpPasswordFile;
             })
             // instance.environmentVariables;
 
