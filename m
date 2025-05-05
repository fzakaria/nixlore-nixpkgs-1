From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pgbackrest: prevent storing secrets in store
Date: Mon, 05 May 2025 14:31:20 +0000
Message-ID: <404384.patch.9d78475ae9a9@nixpkgs.nixlore.dev>
In-Reply-To: <404384@nixpkgs.nixlore.dev>
References: <404384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404384/commits/9d78475ae9a9162d6ae03ad9082e9f4e435f2689
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're not (fully) supporting the related features, yet, we already
prevent accidental storage of secrets in the store. This will also avoid
breaking changes in the future, when those features are properly
supported.
---
 nixos/modules/services/backup/pgbackrest.nix | 56 +++++++++++++++++++-
 1 file changed, 54 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index f361b68cf71a..1e1377818097 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -71,6 +71,23 @@ let
       ) cfg.stanzas
     )
   );
+
+  disabledOption = lib.mkOption {
+    default = null;
+    readOnly = true;
+    internal = true;
+  };
+
+  secretPathOption =
+    with lib.types;
+    lib.mkOption {
+      type = nullOr (pathWith {
+        inStore = false;
+        absolute = true;
+      });
+      default = null;
+      internal = true;
+    };
 in
 
 {
@@ -135,6 +152,22 @@ in
                   The file must be accessible by both the pgbackrest and the postgres users.
                 '';
               };
+
+              # The following options should not be used; they would store secrets in the store.
+              options.azure-key = disabledOption;
+              options.cipher-pass = disabledOption;
+              options.s3-key = disabledOption;
+              options.s3-key-secret = disabledOption;
+              options.s3-kms-key-id = disabledOption; # unsure whether that's a secret or not
+              options.s3-sse-customer-key = disabledOption; # unsure whether that's a secret or not
+              options.s3-token = disabledOption;
+              options.sftp-private-key-passphrase = disabledOption;
+
+              # The following options are not fully supported / tested, yet, but point to files with secrets.
+              # Users can already set those options, but we'll force non-store paths.
+              options.gcs-key = secretPathOption;
+              options.host-cert-file = secretPathOption;
+              options.host-key-file = secretPathOption;
             }
           )
         );
@@ -211,6 +244,11 @@ in
                         defaultText = lib.literalExpression ''if name == "localhost" then null else name'';
                         description = "PostgreSQL host for operating remotely.";
                       };
+
+                      # The following options are not fully supported / tested, yet, but point to files with secrets.
+                      # Users can already set those options, but we'll force non-store paths.
+                      options.host-cert-file = secretPathOption;
+                      options.host-key-file = secretPathOption;
                     }
                   )
                 );
@@ -236,7 +274,14 @@ in
             };
 
             settings = lib.mkOption {
-              type = settingsType;
+              type = lib.types.submodule {
+                freeformType = settingsType;
+
+                # The following options are not fully supported / tested, yet, but point to files with secrets.
+                # Users can already set those options, but we'll force non-store paths.
+                options.tls-server-cert-file = secretPathOption;
+                options.tls-server-key-file = secretPathOption;
+              };
               default = { };
               description = ''
                 An attribute set of options as described in:
@@ -262,7 +307,14 @@ in
     };
 
     settings = lib.mkOption {
-      type = settingsType;
+      type = lib.types.submodule {
+        freeformType = settingsType;
+
+        # The following options are not fully supported / tested, yet, but point to files with secrets.
+        # Users can already set those options, but we'll force non-store paths.
+        options.tls-server-cert-file = secretPathOption;
+        options.tls-server-key-file = secretPathOption;
+      };
       default = { };
       description = ''
         An attribute set of options as described in:
