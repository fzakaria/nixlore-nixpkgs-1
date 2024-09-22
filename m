From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/64] nixos/btrbk: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:42 +0000
Message-ID: <343796.patch.6b97b3b04ca7@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/6b97b3b04ca7f0afcfe40ae2308cdc4d5f47990a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/btrbk.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index fa6c67ff7cbf..7fa67001c4ae 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -252,11 +252,24 @@ in
         cfg.sshAccess;
     };
     users.groups.btrbk = { };
-    systemd.tmpfiles.rules = [
-      "d /var/lib/btrbk 0750 btrbk btrbk"
-      "d /var/lib/btrbk/.ssh 0700 btrbk btrbk"
-      "f /var/lib/btrbk/.ssh/config 0700 btrbk btrbk - StrictHostKeyChecking=accept-new"
-    ];
+    systemd.tmpfiles.settings."10-btrbk" = {
+      "/var/lib/btrbk".d = {
+        user = "btrbk";
+        group = "btrbk";
+        mode = "0750";
+      };
+      "/var/lib/btrbk/.ssh".d = {
+        user = "btrbk";
+        group = "btrbk";
+        mode = "0700";
+      };
+      "/var/lib/btrbk/.ssh/config".f = {
+        user = "btrbk";
+        group = "btrbk";
+        mode = "0700";
+        argument = "StrictHostKeyChecking=accept-new";
+      };
+    };
     environment.etc = mapAttrs'
       (
         name: instance: {
