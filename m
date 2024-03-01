From: "nu-nu-ko" <153512689+nu-nu-ko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vaultwarden: move to /var/lib/vaultwarden in 24.05
Date: Fri, 01 Mar 2024 03:19:22 +0000
Message-ID: <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
In-Reply-To: <292485@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485/commits/d7adf9072663ac98b60bdc70fbe119828672bddc
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/vaultwarden/default.nix | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index b95594dc6c21..97fe6ed6ffff 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -27,7 +27,13 @@ let
       configEnv = lib.concatMapAttrs (name: value: lib.optionalAttrs (value != null) {
         ${nameToEnvVar name} = if lib.isBool value then lib.boolToString value else toString value;
       }) cfg.config;
-    in { DATA_FOLDER = dataDir; } // lib.optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
+    in {
+      DATA_FOLDER = (
+        if lib.versionAtLeast config.system.stateVersion "24.05"
+        then "/var/lib/vaultwarden"
+        else "/var/lib/bitwarden_rs"
+      );
+      } // lib.optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
       WEB_VAULT_FOLDER = "${cfg.webVaultPackage}/share/vaultwarden/vault";
     } // configEnv;
 
@@ -207,16 +213,12 @@ in {
         ProtectKernelTunables = true;
         ProtectProc = "noaccess";
         ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        inherit StateDirectory;
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        StateDirectory = (
+          if lib.versionAtLeast config.system.stateVersion "24.05"
+          then "vaultwarden"
+          else "bitwarden_rs"
+        );
         StateDirectoryMode = "0700";
         RemoveIPC = true;
         NoNewPrivileges = true;
