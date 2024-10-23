From: "Ayman Bagabas" <ayman.bagabas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: customize data directory
Date: Wed, 23 Oct 2024 03:04:09 +0000
Message-ID: <350617.patch.df08ea72fc08@nixpkgs.nixlore.dev>
In-Reply-To: <350617@nixpkgs.nixlore.dev>
References: <350617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350617/commits/df08ea72fc0859d13a3ffc626623aa4c87ca8464
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the ability to customize the data directory where
Calibre-Web stores its data. It uses systemd tmpfiles to create the
directory with the correct permissions.
---
 nixos/modules/services/web-apps/calibre-web.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 0ca9ed2fbcf3..c0fdbaa23435 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -32,9 +32,9 @@ in
 
       dataDir = mkOption {
         type = types.str;
-        default = "calibre-web";
+        default = "/var/lib/calibre-web";
         description = ''
-          The directory below {file}`/var/lib` where Calibre-Web stores its data.
+          The directory where Calibre-Web stores its data.
         '';
       };
 
@@ -107,9 +107,14 @@ in
   };
 
   config = mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-calibre-web".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
     systemd.services.calibre-web = let
-      appDb = "/var/lib/${cfg.dataDir}/app.db";
-      gdriveDb = "/var/lib/${cfg.dataDir}/gdrive.db";
+      appDb = "${cfg.dataDir}/app.db";
+      gdriveDb = "${cfg.dataDir}/gdrive.db";
       calibreWebCmd = "${cfg.package}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
 
       settings = concatStringsSep ", " (
@@ -134,7 +139,6 @@ in
           User = cfg.user;
           Group = cfg.group;
 
-          StateDirectory = cfg.dataDir;
           ExecStartPre = pkgs.writeShellScript "calibre-web-pre-start" (
             ''
               __RUN_MIGRATIONS_AND_EXIT=1 ${calibreWebCmd}
