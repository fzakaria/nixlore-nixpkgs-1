From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/64] nixos/aria2: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:11 +0000
Message-ID: <343796.patch.4190c3c6dfe9@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4190c3c6dfe9a1a1d160fa504a583d8c6b17a1b9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index f0d5c5c8a21e..304ac3b1baf4 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -139,10 +139,18 @@ in
 
     users.groups.aria2.gid = config.ids.gids.aria2;
 
-    systemd.tmpfiles.rules = [
-      "d '${homeDir}' 0770 aria2 aria2 - -"
-      "d '${config.services.aria2.settings.dir}' 0770 aria2 aria2 - -"
-    ];
+    systemd.tmpfiles.settings."10-aria2" = {
+      ${homeDir}.d = {
+        user = "aria2";
+        group = "aria2";
+        mode = "0770";
+      };
+      ${config.services.aria2.settings.dir}.d = {
+        user = "aria2";
+        group = "aria2";
+        mode = "0770";
+      };
+    };
 
     systemd.services.aria2 = {
       description = "aria2 Service";
