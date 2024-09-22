From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/64] nixos/limesurvey: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:45 +0000
Message-ID: <343796.patch.f40a915326cb@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/f40a915326cb0347710c220c671272253487a1db
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/limesurvey.nix  | 40 ++++++++++++++-----
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index dbcd9eae2d29..d09b5384ef97 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -330,15 +330,37 @@ in
       } ];
     };
 
-    systemd.tmpfiles.rules = [
-      "d ${stateDir} 0750 ${user} ${group} - -"
-      "d ${stateDir}/tmp 0750 ${user} ${group} - -"
-      "d ${stateDir}/tmp/assets 0750 ${user} ${group} - -"
-      "d ${stateDir}/tmp/runtime 0750 ${user} ${group} - -"
-      "d ${stateDir}/tmp/upload 0750 ${user} ${group} - -"
-      "d ${stateDir}/credentials 0700 ${user} ${group} - -"
-      "C ${stateDir}/upload 0750 ${user} ${group} - ${cfg.package}/share/limesurvey/upload"
-    ];
+    systemd.tmpfiles.settings."10-limesurvey" = {
+      ${stateDir}.d = {
+        inherit user group;
+        mode = "0750";
+      };
+      "${stateDir}/tmp".d = {
+        inherit user group;
+        mode = "0750";
+      };
+      "${stateDir}/tmp/assets".d = {
+        inherit user group;
+        mode = "0750";
+      };
+      "${stateDir}/tmp/runtime".d = {
+        inherit user group;
+        mode = "0750";
+      };
+      "${stateDir}/tmp/upload".d = {
+        inherit user group;
+        mode = "0750";
+      };
+      "${stateDir}/credentials".d = {
+        inherit user group;
+        mode = "0700";
+      };
+      "${stateDir}/upload".C = {
+        inherit user group;
+        mode = "0750";
+        argument = "${cfg.package}/share/limesurvey/upload";
+      };
+    };
 
     systemd.services.limesurvey-init = {
       wantedBy = [ "multi-user.target" ];
