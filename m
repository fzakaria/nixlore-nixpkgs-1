From: =?utf-8?b?4py/IGNvcmV5ICh0aGV5L3RoZW0p?= <c@rey.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/authelia: add `notifierSmtpTlsPrivateKeyFile`
Date: Thu, 12 Jun 2025 20:21:25 +0000
Message-ID: <416242.patch.836ee826a25f@nixpkgs.nixlore.dev>
In-Reply-To: <416242@nixpkgs.nixlore.dev>
References: <416242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416242/commits/836ee826a25f9c20e6bffd169736d6daa14b8458
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is referenced here: https://www.authelia.com/configuration/methods/secrets/
---
 nixos/modules/services/security/authelia.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index f6f404bd456f..321c1f60240c 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -90,6 +90,14 @@ let
                 '';
               };
 
+              notifierSmtpTlsPrivateKeyFile = mkOption {
+                type = types.nullOr types.path;
+                default = null;
+                description = ''
+                  Path to your private key file used for TLS connection verification with the SMTP server.
+                '';
+              };
+
               oidcIssuerPrivateKeyFile = mkOption {
                 type = types.nullOr types.path;
                 default = null;
@@ -391,6 +399,7 @@ in
               AUTHELIA_NOTIFIER_SMTP_PASSWORD_FILE = instance.secrets.notifierSmtpPasswordFile;
               AUTHELIA_NOTIFIER_SMTP_TLS_CERTIFICATE_CHAIN_FILE =
                 instance.secrets.notifierSmtpTlsCertificateChainFile;
+              AUTHELIA_NOTIFIER_SMTP_TLS_PRIVATE_KEY_FILE = instance.secrets.notifierSmtpTlsPrivateKeyFile;
             })
             // instance.environmentVariables;
 
