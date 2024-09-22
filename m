From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/64] nixos/dolibarr: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:18 +0000
Message-ID: <343796.patch.c69e1e37040b@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/c69e1e37040b924e35bad481d2bd43e212707c46
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dolibarr.nix | 24 +++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 3f9f853e3b25..c771be6899d8 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -226,12 +226,24 @@ in
       dolibarr_mailing_limit_sendbyweb = false;
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group}"
-      "d '${cfg.stateDir}/documents' 0750 ${cfg.user} ${cfg.group}"
-      "f '${cfg.stateDir}/conf.php' 0660 ${cfg.user} ${cfg.group}"
-      "L '${cfg.stateDir}/install.forced.php' - ${cfg.user} ${cfg.group} - ${mkConfigFile "install.forced.php" install}"
-    ];
+    systemd.tmpfiles.settings."10-dolibarr" = {
+      ${cfg.stateDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      "${cfg.stateDir}/documents".d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      "${cfg.stateDir}/conf.php".f = {
+        inherit (cfg) user group;
+        mode = "0660";
+      };
+      "${cfg.stateDir}/install.forced.php".L = {
+        inherit (cfg) user group;
+        argument = mkConfigFile "install.forced.php" install;
+      };
+    };
 
     services.mysql = mkIf cfg.database.createLocally {
       enable = mkDefault true;
