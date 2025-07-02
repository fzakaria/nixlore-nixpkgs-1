From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: move provisioning to separate systemd service
Date: Wed, 02 Jul 2025 20:36:28 +0000
Message-ID: <421902.patch.bd643e65b4b4@nixpkgs.nixlore.dev>
In-Reply-To: <421902@nixpkgs.nixlore.dev>
References: <421902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421902/commits/bd643e65b4b494b7924e53e7ca865afa1f411d45
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 37 ++++++++++++++++------
 nixos/tests/kanidm-provisioning.nix        |  3 ++
 2 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 7483e1463e06..f3e79c67dfc7 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -146,7 +146,7 @@ let
   maybeRecoverAdmin = optionalString (cfg.provision.adminPasswordFile != null) ''
     KANIDM_ADMIN_PASSWORD=$(< ${cfg.provision.adminPasswordFile})
     # We always reset the admin account password if a desired password was specified.
-    if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_ADMIN_PASSWORD ${cfg.package}/bin/kanidmd recover-account -c ${serverConfigFile} admin --from-environment >/dev/null; then
+    if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_ADMIN_PASSWORD ${lib.getExe' cfg.package "kanidmd"} recover-account -c ${serverConfigFile} admin --from-environment >/dev/null; then
       echo "Failed to recover admin account" >&2
       exit 1
     fi
@@ -160,7 +160,7 @@ let
       ''
         KANIDM_IDM_ADMIN_PASSWORD=$(< ${cfg.provision.idmAdminPasswordFile})
         # We always reset the idm_admin account password if a desired password was specified.
-        if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_IDM_ADMIN_PASSWORD ${cfg.package}/bin/kanidmd recover-account -c ${serverConfigFile} idm_admin --from-environment >/dev/null; then
+        if ! KANIDM_RECOVER_ACCOUNT_PASSWORD=$KANIDM_IDM_ADMIN_PASSWORD ${lib.getExe' cfg.package "kanidmd"} recover-account -c ${serverConfigFile} idm_admin --from-environment >/dev/null; then
           echo "Failed to recover idm_admin account" >&2
           exit 1
         fi
@@ -168,7 +168,7 @@ let
     else
       ''
         # Recover idm_admin account
-        if ! recover_out=$(${cfg.package}/bin/kanidmd recover-account -c ${serverConfigFile} idm_admin -o json); then
+        if ! recover_out=$(${lib.getExe' cfg.package "kanidmd"} recover-account -c ${serverConfigFile} idm_admin -o json); then
           echo "$recover_out" >&2
           echo "kanidm provision: Failed to recover admin account" >&2
           exit 1
@@ -188,7 +188,7 @@ let
     else
       provisionStateJson;
 
-  postStartScript = pkgs.writeShellScript "post-start" ''
+  provisionScript = pkgs.writeShellScriptBin "kanidm-provision" ''
     set -euo pipefail
 
     # Wait for the kanidm server to come online
@@ -199,7 +199,7 @@ let
     do
       sleep 1
       if [[ "$count" -eq 30 ]]; then
-        echo "Tried for at least 30 seconds, giving up..."
+        echo "Tried for at least 30 seconds, giving up..." >&2
         exit 1
       fi
       count=$((++count))
@@ -895,7 +895,7 @@ in
     };
 
     systemd.services.kanidm = mkIf cfg.enableServer {
-      description = "kanidm identity management daemon";
+      description = "Kanidm identity management daemon";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       serviceConfig = mkMerge [
@@ -917,8 +917,7 @@ in
           StateDirectory = "kanidm";
           StateDirectoryMode = "0700";
           RuntimeDirectory = "kanidmd";
-          ExecStart = "${cfg.package}/bin/kanidmd server -c ${serverConfigFile}";
-          ExecStartPost = mkIf cfg.provision.enable postStartScript;
+          ExecStart = "${lib.getExe' cfg.package "kanidmd"} server -c ${serverConfigFile}";
           User = "kanidm";
           Group = "kanidm";
 
@@ -946,6 +945,24 @@ in
       ];
     };
 
+    systemd.services.kanidm-provision = mkIf cfg.provision.enable {
+      description = "Kanidm provisioning";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "kanidm.service" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = lib.getExe provisionScript;
+        inherit (config.systemd.services.kanidm.serviceConfig)
+          User
+          Group
+          BindPaths
+          BindReadOnlyPaths
+          ;
+      };
+      environment.RUST_LOG = "info";
+    };
+
     systemd.services.kanidm-unixd = mkIf cfg.enablePam {
       description = "Kanidm PAM daemon";
       wantedBy = [ "multi-user.target" ];
@@ -960,7 +977,7 @@ in
           CacheDirectory = "kanidm-unixd";
           CacheDirectoryMode = "0700";
           RuntimeDirectory = "kanidm-unixd";
-          ExecStart = "${cfg.package}/bin/kanidm_unixd";
+          ExecStart = lib.getExe' cfg.package "kanidm_unixd";
           User = "kanidm-unixd";
           Group = "kanidm-unixd";
 
@@ -1002,7 +1019,7 @@ in
         clientConfigFile
       ];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/kanidm_unixd_tasks";
+        ExecStart = lib.getExe' cfg.package "kanidm_unixd_tasks";
 
         BindReadOnlyPaths = [
           "/nix/store"
diff --git a/nixos/tests/kanidm-provisioning.nix b/nixos/tests/kanidm-provisioning.nix
index 1c6c6845a74d..88bda21852ff 100644
--- a/nixos/tests/kanidm-provisioning.nix
+++ b/nixos/tests/kanidm-provisioning.nix
@@ -328,6 +328,8 @@ in
           provision.wait_until_succeeds("curl -Lsf https://${serverDomain} | grep Kanidm")
           if pw is None:
               pw = provision.succeed("su - kanidm -c 'kanidmd recover-account -c ${serverConfigFile} idm_admin 2>&1 | rg -o \'[A-Za-z0-9]{48}\' '").strip().removeprefix("'").removesuffix("'")
+          else:
+            provision.wait_for_unit("kanidm-provision.service")
           out = provision.succeed(f"KANIDM_PASSWORD={pw} kanidm login -D idm_admin")
           assert_contains(out, "Login Success for idm_admin")
 
@@ -337,6 +339,7 @@ in
 
       with subtest("Test Provisioning - credentialProvision"):
           provision.succeed('${specialisations}/credentialProvision/bin/switch-to-configuration test')
+          provision.succeed("systemctl restart kanidm-provision.service")
           provision_login("${provisionIdmAdminPassword}")
 
           # Make sure neither password is logged
