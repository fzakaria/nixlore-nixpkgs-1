From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/64] nixos/cloudlog: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:16 +0000
Message-ID: <343796.patch.4dcf31401ba1@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4dcf31401ba13a6004b0731ddb515c1587fa1c4c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/cloudlog.nix | 26 +++++++++++---------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
index 6550d112d537..43fb82066494 100644
--- a/nixos/modules/services/web-apps/cloudlog.nix
+++ b/nixos/modules/services/web-apps/cloudlog.nix
@@ -480,17 +480,21 @@ in
           };
         };
       };
-      tmpfiles.rules = let
-        group = config.services.nginx.group;
-      in [
-        "d ${cfg.dataDir}                0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/updates        0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/uploads        0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/backup         0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/logbook        0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/assets/json    0750 ${cfg.user} ${group} - -"
-        "d ${cfg.dataDir}/assets/qslcard 0750 ${cfg.user} ${group} - -"
-      ];
+      tmpfiles.settings."10-cloudlog" = let
+        defaultConfig = {
+          inherit (cfg) user;
+          inherit (config.services.nginx.group) group;
+          mode = "0750";
+        };
+      in {
+        ${cfg.dataDir}.d = defaultConfig;
+        "${cfg.dataDir}/updates".d = defaultConfig;
+        "${cfg.dataDir}/uploads".d = defaultConfig;
+        "${cfg.dataDir}/backup".d = defaultConfig;
+        "${cfg.dataDir}/logbook".d = defaultConfig;
+        "${cfg.dataDir}/assets/json".d = defaultConfig;
+        "${cfg.dataDir}/assets/qslcard".d = defaultConfig;
+      };
     };
 
     users.users."${cfg.user}" = {
