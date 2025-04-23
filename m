From: "nino" <nino.faivre@netc.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: make use of systemd-credentials for provision instead of BindReadOnlyPaths
Date: Wed, 23 Apr 2025 16:59:38 +0000
Message-ID: <401179.patch.2f7a6df9d209@nixpkgs.nixlore.dev>
In-Reply-To: <401179@nixpkgs.nixlore.dev>
References: <401179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401179/commits/2f7a6df9d20973a18be250994f41b9055b92d5ca
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 112 +++++++++++++++++----
 1 file changed, 92 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 67b219595458..58ce83ba83a3 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -46,22 +46,57 @@ let
   serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.serverSettings);
   clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.clientSettings);
   unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unixSettings);
-  provisionSecretFiles = filter (x: x != null) (
-    [
-      cfg.provision.idmAdminPasswordFile
-      cfg.provision.adminPasswordFile
-    ]
-    ++ optional (cfg.provision.extraJsonFile != null) cfg.provision.extraJsonFile
-    ++ mapAttrsToList (_: x: x.basicSecretFile) cfg.provision.systems.oauth2
-  );
-  secretDirectories = unique (
-    map builtins.dirOf (
+  provisionSecretFilesToSystemdCredential =
+    (builtins.foldl'
+      (
+        acc:
+        { name, value }:
+        {
+          index = acc.index + 1;
+          result = acc.result // {
+            "provision.systems.oauth2.${name}.basicSecretFile" = {
+              # using ${name} instead of ${acc.index} would imply many edge cases to comply with systemd credentials
+              # naming (len < 255, no '/' or ':' or char outside of ascii range [32,127)) while avoiding collisions
+              credentialName = "provision.systems.oauth2.${toString acc.index}.basicSecretFile";
+              hostFilePath = value.basicSecretFile;
+            };
+          };
+        }
+      )
+      {
+        result = { };
+        index = 0;
+      }
+      (
+        builtins.filter (x: x.value.basicSecretFile != null) (lib.attrsToList cfg.provision.systems.oauth2)
+      )
+    ).result
+    // (builtins.foldl'
+      (
+        acc: el:
+        if cfg.provision."${el}" != null then
+          acc
+          // {
+            "provision.${el}" = {
+              credentialName = "provision.${el}";
+              hostFilePath = cfg.provision."${el}";
+            };
+          }
+        else
+          acc
+      )
+      { }
       [
-        cfg.serverSettings.tls_chain
-        cfg.serverSettings.tls_key
+        "adminPasswordFile"
+        "idmAdminPasswordFile"
+        "extraJsonFile"
       ]
-      ++ optionals cfg.provision.enable provisionSecretFiles
-    )
+    );
+  secretDirectories = unique (
+    map builtins.dirOf ([
+      cfg.serverSettings.tls_chain
+      cfg.serverSettings.tls_key
+    ])
   );
 
   # Merge bind mount paths and remove paths where a prefix is already mounted.
@@ -147,7 +182,9 @@ let
   # Only recover the admin account if a password should explicitly be provisioned
   # for the account. Otherwise it is not needed for provisioning.
   maybeRecoverAdmin = optionalString (cfg.provision.adminPasswordFile != null) ''
-    KANIDM_ADMIN_PASSWORD=$(< ${cfg.provision.adminPasswordFile})
+    KANIDM_ADMIN_PASSWORD=$(< ''${CREDENTIALS_DIRECTORY}/${
+      provisionSecretFilesToSystemdCredential."provision.adminPasswordFile".credentialName
+    })
     # We always reset the admin account password if a desired password was specified.
     if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_ADMIN_PASSWORD ${cfg.package}/bin/kanidmd recover-account -c ${serverConfigFile} admin --from-environment >/dev/null; then
       echo "Failed to recover admin account" >&2
@@ -161,7 +198,9 @@ let
   recoverIdmAdmin =
     if cfg.provision.idmAdminPasswordFile != null then
       ''
-        KANIDM_IDM_ADMIN_PASSWORD=$(< ${cfg.provision.idmAdminPasswordFile})
+        KANIDM_IDM_ADMIN_PASSWORD=$(< ''${CREDENTIALS_DIRECTORY}/${
+          provisionSecretFilesToSystemdCredential."provision.idmAdminPasswordFile".credentialName
+        })
         # We always reset the idm_admin account password if a desired password was specified.
         if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_IDM_ADMIN_PASSWORD ${cfg.package}/bin/kanidmd recover-account -c ${serverConfigFile} idm_admin --from-environment >/dev/null; then
           echo "Failed to recover idm_admin account" >&2
@@ -184,10 +223,35 @@ let
       '';
 
   finalJson =
-    if cfg.provision.extraJsonFile != null then
-      "<(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${provisionStateJson} ${cfg.provision.extraJsonFile})"
-    else
-      provisionStateJson;
+    let
+      unpatchedJsonFile =
+        if cfg.provision.extraJsonFile != null then
+          ''<(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${provisionStateJson} ''${CREDENTIALS_DIRECTORY}/${
+            provisionSecretFilesToSystemdCredential."provision.extraJsonFile".credentialName
+          })''
+        else
+          provisionStateJson;
+      jqPatchToReplaceHostSecretsBySystemdCredentials =
+        (builtins.foldl'
+          (
+            acc:
+            { name, ... }:
+            ''${acc}.systems.oauth2."${name}".basicSecretFile=($credentialsDirectory + "/${
+              provisionSecretFilesToSystemdCredential."provision.systems.oauth2.${name}.basicSecretFile".credentialName
+            }") | ''
+          )
+          ""
+          (
+            builtins.filter (x: x.value.basicSecretFile != null) (lib.attrsToList cfg.provision.systems.oauth2)
+          )
+        )
+        + " .";
+    in
+    ''
+      <(
+            ${lib.getExe pkgs.jq} --arg credentialsDirectory "$CREDENTIALS_DIRECTORY" \
+              '${jqPatchToReplaceHostSecretsBySystemdCredentials}' ${unpatchedJsonFile}
+          )'';
 
   postStartScript = pkgs.writeShellScript "post-start" ''
     set -euo pipefail
@@ -885,6 +949,14 @@ in
           }
         )
         {
+          LoadCredential = (
+            [ ]
+            ++ optionals cfg.provision.enable (
+              map (v: "${v.credentialName}:${v.hostFilePath}") (
+                builtins.attrValues provisionSecretFilesToSystemdCredential
+              )
+            )
+          );
           StateDirectory = "kanidm";
           StateDirectoryMode = "0700";
           RuntimeDirectory = "kanidmd";
