From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/64] nixos/gitea: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:04 +0000
Message-ID: <343796.patch.40ed67a652c2@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/40ed67a652c27070703c83c316e9f48d4395c444
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 53 +++++++++++++++------------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index d43250c88268..7abcbdc650f7 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -492,33 +492,40 @@ in
       ];
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dump.backupDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.dump.backupDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.repositoryRoot}' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.repositoryRoot}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.customDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.customDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/data' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.stateDir}/.ssh' 0700 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.stateDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.customDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.customDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.stateDir}/data' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
+    systemd.tmpfiles.settings."10-gitea" = let
+      defaultConfig = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    in {
+      ${cfg.dump.backupDir}.d = defaultConfig;
+      ${cfg.dump.backupDir}.z = defaultConfig;
+      ${cfg.repositoryRoot}.d = defaultConfig;
+      ${cfg.repositoryRoot}.z = defaultConfig;
+
+      ${cfg.stateDir}.d = defaultConfig;
+      "${cfg.stateDir}/conf".d = defaultConfig;
+      ${cfg.customDir}.d = defaultConfig;
+      "${cfg.customDir}/conf".d = defaultConfig;
+      "${cfg.stateDir}/data".d = defaultConfig;
+      "${cfg.stateDir}/log".d = defaultConfig;
+      ${cfg.stateDir}.z = defaultConfig;
+      "${cfg.stateDir}/.ssh".z = defaultConfig // { mode = "0700"; };
+      "${cfg.stateDir}/conf".z = defaultConfig;
+      ${cfg.customDir}.z = defaultConfig;
+      "${cfg.customDir}/conf".z = defaultConfig;
+      "${cfg.stateDir}/data".z = defaultConfig;
+      "${cfg.stateDir}/log".z = defaultConfig;
 
       # If we have a folder or symlink with gitea locales, remove it
       # And symlink the current gitea locales in place
-      "L+ '${cfg.stateDir}/conf/locale' - - - - ${cfg.package.out}/locale"
+      "${cfg.stateDir}/conf/locale"."L+".argument = "${cfg.package.out}/locale";
 
-    ] ++ lib.optionals cfg.lfs.enable [
-      "d '${cfg.lfs.contentDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "z '${cfg.lfs.contentDir}' 0750 ${cfg.user} ${cfg.group} - -"
-    ];
+      ${cfg.lfs.contentDir} = lib.mkIf cfg.lfs.enable {
+        d = defaultConfig;
+        z = defaultConfig;
+      };
+    };
 
     systemd.services.gitea = {
       description = "gitea";
