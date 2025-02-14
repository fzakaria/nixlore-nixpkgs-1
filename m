From: "Cody Allen" <cody@brainf.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security.acme: support encrypted credentials
Date: Fri, 14 Feb 2025 13:48:00 +0000
Message-ID: <382053.patch.db6cc76c6849@nixpkgs.nixlore.dev>
In-Reply-To: <382053@nixpkgs.nixlore.dev>
References: <382053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382053/commits/db6cc76c68499726e7aab83f79b4a09af6c7fa3d
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an `encryptedCredentialFiles` option to the `security.acme`
module which is similar to the current `credentialFiles` option but
expects a file encrypted via `systemd-creds encrypt`.

See the option description for example usage.

Resolves #206020.
---
 nixos/modules/security/acme/default.nix | 37 ++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 58ab3623223d..549f0f827d4f 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -464,10 +464,14 @@ let
 
             EnvironmentFile = lib.mkIf (data.environmentFile != null) data.environmentFile;
 
-            Environment = lib.mapAttrsToList (k: v: ''"${k}=%d/${k}"'') data.credentialFiles;
+            Environment = lib.mapAttrsToList (k: v: ''"${k}=%d/${k}"'') (
+              data.credentialFiles // data.encryptedCredentialFiles
+            );
 
             LoadCredential = lib.mapAttrsToList (k: v: "${k}:${v}") data.credentialFiles;
 
+            LoadCredentialEncrypted = lib.mapAttrsToList (k: v: "${k}:${v}") data.encryptedCredentialFiles;
+
             # Run as root (Prefixed with +)
             ExecStartPost =
               "+"
@@ -774,6 +778,30 @@ let
           '';
         };
 
+        encryptedCredentialFiles = lib.mkOption {
+          type = lib.types.attrsOf (lib.types.path);
+          inherit (defaultAndText "encryptedCredentialFiles" { }) default defaultText;
+          description = ''
+            Environment variables suffixed by "_FILE" to set for the cert's service
+            for your selected dnsProvider.
+            This allows to securely pass credential files to lego by leveraging systemd
+            credentials.
+            This is similar to {option}`security.acme.certs.''${cert}.credentialFiles`
+            but expects the file to be encrypted with {command}`systemd-creds encrypt`
+            so it can be loaded with `LoadCredentialEncrypted`. Note that the `--name`
+            argument to `systemd-creds` needs to match the file environment variable name.
+            For example:
+            {command}`systemd-creds encrypt --name RFC2136_TSIG_SECRET_FILE secret.txt /etc/credstore.encrypted/tsig-secret-example.org`
+            To find out what values you need to set, consult the documentation at
+            <https://go-acme.github.io/lego/dns/> for the corresponding dnsProvider.
+          '';
+          example = lib.literalExpression ''
+            {
+              "RFC2136_TSIG_SECRET_FILE" = "/etc/credstore.encrypted/tsig-secret-example.org";
+            }
+          '';
+        };
+
         dnsPropagationCheck = lib.mkOption {
           type = lib.types.bool;
           inherit (defaultAndText "dnsPropagationCheck" true) default defaultText;
@@ -1147,6 +1175,13 @@ in
                 When passing a certificate signing request both `security.acme.certs.${cert}.csr` and `security.acme.certs.${cert}.csrKey` need to be set.
               '';
             }
+            {
+              assertion = lib.all (lib.hasSuffix "_FILE") (lib.attrNames data.encryptedCredentialFiles);
+              message = ''
+                Option `security.acme.certs.${cert}.encryptedCredentialFiles` can only be
+                used for variables suffixed by "_FILE".
+              '';
+            }
           ]) cfg.certs
         ));
 
