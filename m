From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: make state directory configurable
Date: Fri, 05 Jan 2024 01:35:57 +0000
Message-ID: <278811.patch.dd2c6b0538f2@nixpkgs.nixlore.dev>
In-Reply-To: <278811@nixpkgs.nixlore.dev>
References: <278811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278811/commits/dd2c6b0538f29277fe8643ba827f9f8c656ca422
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposes the directory where vaultwarden will keep its state as an
option (useful if e.g. /var/lib is not kept between reboots). While it
is currently possible to override the required options without adjusting
the module, it is somewhat awkward.
---
 .../services/security/vaultwarden/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 14bbfa95a9ca..807fa82e9981 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -25,7 +25,7 @@ let
       configEnv = concatMapAttrs (name: value: optionalAttrs (value != null) {
         ${nameToEnvVar name} = if isBool value then boolToString value else toString value;
       }) cfg.config;
-    in { DATA_FOLDER = "/var/lib/bitwarden_rs"; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
+    in { DATA_FOLDER = cfg.stateDir; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
       WEB_VAULT_FOLDER = "${cfg.webVaultPackage}/share/vaultwarden/vault";
     } // configEnv;
 
@@ -57,6 +57,14 @@ in {
       '';
     };
 
+    stateDir = mkOption {
+      type = str;
+      default = "/var/lib/bitwarden_rs";
+      description = lib.mdDoc ''
+        The directury in which vaultwarden will keep its state.
+      '';
+    };
+
     config = mkOption {
       type = attrsOf (nullOr (oneOf [ bool int str ]));
       default = {
@@ -193,8 +201,7 @@ in {
         ProtectHome = "true";
         ProtectSystem = "strict";
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-        StateDirectory = "bitwarden_rs";
-        StateDirectoryMode = "0700";
+        BindPaths = [ cfg.stateDir ];
         Restart = "always";
       };
       wantedBy = [ "multi-user.target" ];
@@ -204,7 +211,7 @@ in {
       aliases = [ "backup-bitwarden_rs.service" ];
       description = "Backup vaultwarden";
       environment = {
-        DATA_FOLDER = "/var/lib/bitwarden_rs";
+        DATA_FOLDER = cfg.stateDir;
         BACKUP_FOLDER = cfg.backupDir;
       };
       path = with pkgs; [ sqlite ];
@@ -230,6 +237,10 @@ in {
       };
       wantedBy = [ "multi-user.target" ];
     };
+
+    systemd.tmpfiles.rules = [
+      "d '${cfg.stateDir}' 0750 ${user} ${group} - -"
+    ];
   };
 
   # uses attributes of the linked package
