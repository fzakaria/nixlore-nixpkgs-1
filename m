From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mautrix-telegram: add package
Date: Sat, 19 Apr 2025 16:27:01 +0000
Message-ID: <400113.patch.a933752eca5a@nixpkgs.nixlore.dev>
In-Reply-To: <400113@nixpkgs.nixlore.dev>
References: <400113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400113/commits/a933752eca5a2310bb4aff6d4f68ac174393740d
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-telegram.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index f3adbc26ab58..74f18923d790 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -18,6 +18,8 @@ in
     services.mautrix-telegram = {
       enable = lib.mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
 
+      package = lib.mkPackageOption pkgs "mautrix-telegram" { };
+
       settings = lib.mkOption rec {
         apply = lib.recursiveUpdate default;
         inherit (settingsFormat) type;
@@ -201,7 +203,7 @@ in
 
           # generate the appservice's registration file if absent
           if [ ! -f '${registrationFile}' ]; then
-            ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
+            ${cfg.package}/bin/mautrix-telegram \
               --generate-registration \
               --config='${settingsFile}' \
               --registration='${registrationFile}'
@@ -220,9 +222,9 @@ in
 
           umask $old_umask
         ''
-        + lib.optionalString (pkgs.mautrix-telegram ? alembic) ''
+        + lib.optionalString (cfg.package ? alembic) ''
           # run automatic database init and migration scripts
-          ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
+          ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
         '';
 
       serviceConfig = {
@@ -238,13 +240,13 @@ in
         ProtectControlGroups = true;
 
         PrivateTmp = true;
-        WorkingDirectory = pkgs.mautrix-telegram; # necessary for the database migration scripts to be found
+        WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
         StateDirectory = baseNameOf dataDir;
         UMask = "0027";
         EnvironmentFile = cfg.environmentFile;
 
         ExecStart = ''
-          ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
+          ${cfg.package}/bin/mautrix-telegram \
             --config='${settingsFile}'
         '';
       };
