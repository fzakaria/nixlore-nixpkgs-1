From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/64] nixos/zookeeper: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:29 +0000
Message-ID: <343796.patch.9e0755d928b1@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/9e0755d928b110c0ddef231f065d768f2da33de6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zookeeper.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index 3861a3cd2f4d..52fab75fe439 100644
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -118,10 +118,16 @@ in {
   config = mkIf cfg.enable {
     environment.systemPackages = [cfg.package];
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' 0700 zookeeper - - -"
-      "Z '${cfg.dataDir}' 0700 zookeeper - - -"
-    ];
+    systemd.tmpfiles.settings."10-zookeeper".${cfg.dataDir} = {
+      d = {
+        user = "zookeeper";
+        mode = "0700";
+      };
+      Z = {
+        user = "zookeeper";
+        mode = "0700";
+      };
+    };
 
     systemd.services.zookeeper = {
       description = "Zookeeper Daemon";
