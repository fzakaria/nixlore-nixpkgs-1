From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/64] nixos/mediawiki: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:21 +0000
Message-ID: <343796.patch.4a18ab06d889@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4a18ab06d8894b66a1036c3342b5eb9f24a2aff5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mediawiki.nix | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index eeb8d03f1902..ecd58cfe00c6 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -589,13 +589,24 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${stateDir}' 0750 ${user} ${group} - -"
-      "d '${cacheDir}' 0750 ${user} ${group} - -"
-    ] ++ optionals (cfg.uploadsDir != null) [
-      "d '${cfg.uploadsDir}' 0750 ${user} ${group} - -"
-      "Z '${cfg.uploadsDir}' 0750 ${user} ${group} - -"
-    ];
+    systemd.tmpfiles.settings."10-mediawiki" = {
+      ${stateDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      ${cacheDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      ${cfg.uploadsDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      ${cfg.uploadsDir}.Z = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    };
 
     systemd.services.mediawiki-init = {
       wantedBy = [ "multi-user.target" ];
