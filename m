From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/photoprism: use PHOTOPRISM_ADMIN_PASSWORD_FILE
Date: Wed, 14 May 2025 18:35:16 +0000
Message-ID: <407100.patch.53f95e2ea8b5@nixpkgs.nixlore.dev>
In-Reply-To: <407100@nixpkgs.nixlore.dev>
References: <407100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407100/commits/53f95e2ea8b582ac3d4aca699baae9b45fb3dadf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/photoprism.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index cb10d64bed7e..0b0cd3383fcd 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -116,7 +116,7 @@ in
 
         LoadCredential = lib.optionalString (
           cfg.passwordFile != null
-        ) "PHOTOPRISM_ADMIN_PASSWORD:${cfg.passwordFile}";
+        ) "PHOTOPRISM_ADMIN_PASSWORD_FILE:${cfg.passwordFile}";
 
         LockPersonality = true;
         PrivateDevices = true;
@@ -146,19 +146,17 @@ in
       wantedBy = [ "multi-user.target" ];
       environment = env;
 
-      # reminder: easier password configuration will come in https://github.com/photoprism/photoprism/pull/2302
       preStart = ''
         ln -sf ${manage} photoprism-manage
-
         ${lib.optionalString (cfg.passwordFile != null) ''
-          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
+          export PHOTOPRISM_ADMIN_PASSWORD_FILE=$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD_FILE
         ''}
         exec ${cfg.package}/bin/photoprism migrations run -f
       '';
 
       script = ''
         ${lib.optionalString (cfg.passwordFile != null) ''
-          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
+          export PHOTOPRISM_ADMIN_PASSWORD_FILE=$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD_FILE
         ''}
         exec ${cfg.package}/bin/photoprism start
       '';
