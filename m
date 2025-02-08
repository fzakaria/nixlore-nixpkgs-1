From: "DrakeTDL" <DrakeTDL@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: fix major bugs and example/desc
Date: Sat, 08 Feb 2025 21:18:22 +0000
Message-ID: <380462.patch.bb7384100927@nixpkgs.nixlore.dev>
In-Reply-To: <380462@nixpkgs.nixlore.dev>
References: <380462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380462/commits/bb7384100927a1e19823fe98d1617b114113e838
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

password var in systemd service was not an empty str if passwordFile was null

plugins_path/scrapers_path were being set to an empty str if pluginType was default
---
 nixos/modules/services/web-apps/stash.nix | 12 ++++++------
 nixos/tests/stash.nix                     |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 60c8ad8a8eb4..8c1be10ab5de 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -116,8 +116,8 @@ let
           {
             stash = [
               {
-                Path = "/media/drive/videos";
-                ExcludeImage = true;
+                path = "/media/drive/videos";
+                excludeimage = true;
               }
             ];
           }
@@ -422,7 +422,7 @@ in
         default = null;
         example = "/path/to/password/file";
         description = ''
-          Path to file containing password for login.
+          Path to file containing a bcrypt-hashed password for login.
 
           ::: {.warning}
             This option takes precedence over {option}`services.stash.settings.password`
@@ -475,8 +475,8 @@ in
 
     services.stash.settings = {
       username = mkIf (cfg.username != null) cfg.username;
-      plugins_path = mkIf (!cfg.mutablePlugins) cfg.plugins;
-      scrapers_path = mkIf (!cfg.mutableScrapers) cfg.scrapers;
+      plugins_path = mkIf (!cfg.mutablePlugins && cfg.plugins != "") cfg.plugins;
+      scrapers_path = mkIf (!cfg.mutableScrapers && cfg.scrapers != "") cfg.scrapers;
     };
 
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.port ];
@@ -514,7 +514,7 @@ in
               install -d ${cfg.settings.generated}
               if [[ ! -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${cfg.passwordFile}) \
+                  password=${optionalString (cfg.passwordFile != null) "$(< ${cfg.passwordFile})"} \
                   jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
                   sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
                   ${lib.getExe pkgs.yq-go} '
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..2f75c7ede241 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix (
         enable = true;
 
         username = "test";
-        passwordFile = pkgs.writeText "stash-password" "MyPassword";
+        passwordFile = pkgs.writeText "stash-password" "$2y$10$VcuMbQR7Lfh4gyLkDsidJ.tHpQdRfKXQzVcU/.oI7MmNNuwGMUjaq"; # MyPassword
 
         jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
         sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
