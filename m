From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/64] nixos/filesystems: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:09 +0000
Message-ID: <343796.patch.c0c290805473@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/c0c2908054733e541d926365a36daa766ab6bca4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 5c95cd3d451e..44eb3856e5f2 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -436,10 +436,18 @@ in
         };
       };
 
-    systemd.tmpfiles.rules = [
-      "d /run/keys 0750 root ${toString config.ids.gids.keys}"
-      "z /run/keys 0750 root ${toString config.ids.gids.keys}"
-    ];
+    systemd.tmpfiles.settings."10-filesystems"."/run/keys" = {
+      d = {
+        user = "root";
+        group = toString config.ids.gids.keys;
+        mode = "0750";
+      };
+      z = {
+        user = "root";
+        group = toString config.ids.gids.keys;
+        mode = "0750";
+      };
+    };
 
     # Sync mount options with systemd's src/core/mount-setup.c: mount_table.
     boot.specialFileSystems = {
