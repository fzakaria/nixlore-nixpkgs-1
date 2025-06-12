From: =?utf-8?b?4py/IGNvcmV5ICh0aGV5L3RoZW0p?= <c@rey.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/authelia: add `notifierSmtpTlsCertificateChainFile`
Date: Thu, 12 Jun 2025 20:21:24 +0000
Message-ID: <416242.patch.446d6af476fe@nixpkgs.nixlore.dev>
In-Reply-To: <416242@nixpkgs.nixlore.dev>
References: <416242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416242/commits/446d6af476fe3f7b892652f16a8da1d71b50efac
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is referenced here: https://www.authelia.com/configuration/methods/secrets/
---
 nixos/modules/services/security/authelia.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index e755159285bb..f6f404bd456f 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -82,6 +82,14 @@ let
                 '';
               };
 
+              notifierSmtpTlsCertificateChainFile = mkOption {
+                type = types.nullOr types.path;
+                default = null;
+                description = ''
+                  Path to your certificate chain file used for TLS connection verification with the SMTP server.
+                '';
+              };
+
               oidcIssuerPrivateKeyFile = mkOption {
                 type = types.nullOr types.path;
                 default = null;
@@ -381,6 +389,8 @@ in
               AUTHELIA_SESSION_SECRET_FILE = instance.secrets.sessionSecretFile;
               AUTHELIA_IDENTITY_PROVIDERS_OIDC_HMAC_SECRET_FILE = instance.secrets.oidcHmacSecretFile;
               AUTHELIA_NOTIFIER_SMTP_PASSWORD_FILE = instance.secrets.notifierSmtpPasswordFile;
+              AUTHELIA_NOTIFIER_SMTP_TLS_CERTIFICATE_CHAIN_FILE =
+                instance.secrets.notifierSmtpTlsCertificateChainFile;
             })
             // instance.environmentVariables;
 
