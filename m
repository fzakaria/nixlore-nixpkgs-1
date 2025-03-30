From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] nixos/spliit: use LoadCredential for dbpasswordfile
Date: Sun, 30 Mar 2025 14:08:24 +0000
Message-ID: <394621.patch.676c591fe5b9@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/676c591fe5b9dde1e72d034cdacef2e73b033b8f
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/spliit.nix | 32 ++++++++++++++--------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index 66183f775b88..bde323d5f72a 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -136,25 +136,33 @@ in
         cfg.settings
       ];
 
-      preStart = lib.mkIf (cfg.database.passwordFile != null) ''
-        DATABASE_PASSWORD="$(cat ${cfg.database.passwordFile})"
-
-        POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.name}?host=${cfg.database.hostname}:${toString cfg.database.port}";
-
-        echo -n "POSTGRES_PRISMA_URL=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
-        echo -n "POSTGRES_URL_NON_POOLING=\"$POSTGRES_PRISMA_URL\"" > /run/spliit/.env
-      '';
-
       serviceConfig = {
-        EnvironmentFile = lib.mkIf (cfg.database.passwordFile != null) "/run/spliit/.env";
         Type = "simple";
 
         StateDirectory = "spliit";
-        ExecStart = lib.getExe cfg.package;
+        ExecStart =
+          if (cfg.database.passwordFile != null) then
+            lib.getExe (
+              pkgs.writeShellScriptBin "spliit-passwordFile" ''
+                set -eu
+                DATABASE_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/dbpasswordfile)"
+
+                POSTGRES_PRISMA_URL="postgresql://${cfg.database.user}:$DATABASE_PASSWORD@${cfg.database.hostname}:${toString cfg.database.port}/${cfg.database.name}";
+
+                export POSTGRES_PRISMA_URL="$POSTGRES_PRISMA_URL"
+                export POSTGRES_URL_NON_POOLING="$POSTGRES_PRISMA_URL"
+
+                exec ${lib.getExe cfg.package}
+              ''
+            )
+          else
+            lib.getExe cfg.package;
         Restart = "always";
         User = cfg.user;
         Group = cfg.group;
-        LoadCredential = lib.mkIf (cfg.secretFile != null) "env-secrets:${cfg.secretFile}";
+        LoadCredential =
+          lib.optional (cfg.secretFile != null) "env-secrets:${cfg.secretFile}"
+          ++ (lib.optional (cfg.database.passwordFile != null) "dbpasswordfile:${cfg.database.passwordFile}");
         DynamicUser = true;
 
         # Hardening
