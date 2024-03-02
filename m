From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: make state directory configurable
Date: Sat, 02 Mar 2024 19:08:04 +0000
Message-ID: <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
In-Reply-To: <292851@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851/commits/5954b49408b65c7d90df6106021512ea6e39e8ae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposes the directory where vaultwarden will keep its state as an
option (useful if e.g. /var/lib is not kept between reboots). While it
is currently possible to override the required options without adjusting
the module, it is somewhat awkward.
---
 .../services/security/vaultwarden/default.nix | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 470db735bf64..e61c0dff4464 100644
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
 
@@ -58,6 +58,14 @@ in {
       example = "/var/backup/vaultwarden";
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
@@ -194,10 +202,13 @@ in {
         ProtectHome = "true";
         ProtectSystem = "strict";
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-        StateDirectory = "bitwarden_rs";
-        StateDirectoryMode = "0700";
         Restart = "always";
-      };
+      } // (if lib.hasPrefix "/var/lib/" cfg.stateDir then {
+        StateDirectory = builtins.baseNameOf cfg.stateDir;
+        StateDirectoryMode = "0700";
+      } else {
+        BindPaths = [ cfg.stateDir ];
+      });
       wantedBy = [ "multi-user.target" ];
     };
 
@@ -205,7 +216,7 @@ in {
       aliases = [ "backup-bitwarden_rs.service" ];
       description = "Backup vaultwarden";
       environment = {
-        DATA_FOLDER = "/var/lib/bitwarden_rs";
+        DATA_FOLDER = cfg.stateDir;
         BACKUP_FOLDER = cfg.backupDir;
       };
       path = with pkgs; [ sqlite ];
