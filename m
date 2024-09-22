From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/64] nixos/kavita: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:17 +0000
Message-ID: <343796.patch.3b0706543dfe@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/3b0706543dfe0232d5f56be1c753446a68f670e9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index fe22d28af5d0..0ab6446f83e7 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -86,10 +86,16 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}'        0750 ${cfg.user} ${cfg.user} - -"
-      "d '${cfg.dataDir}/config' 0750 ${cfg.user} ${cfg.user} - -"
-    ];
+    systemd.tmpfiles.settings."10-kavita" = {
+      ${cfg.dataDir}.d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+      "${cfg.dataDir}/config".d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+    };
 
     users = {
       users.${cfg.user} = {
