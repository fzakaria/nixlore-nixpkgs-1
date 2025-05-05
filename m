From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tasks/filesystems/btrfs: remove unessesary enableAutoScrub var
Date: Mon, 05 May 2025 15:06:00 +0000
Message-ID: <404393.patch.55cbfd16a540@nixpkgs.nixlore.dev>
In-Reply-To: <404393@nixpkgs.nixlore.dev>
References: <404393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404393/commits/55cbfd16a540f7fc5daee52811683510a586bb15
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/btrfs.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 5794e4c19fe6..51da1838a46b 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -12,8 +12,7 @@ let
 
   cfgScrub = config.services.btrfs.autoScrub;
 
-  enableAutoScrub = cfgScrub.enable;
-  enableBtrfs = inInitrd || inSystem || enableAutoScrub;
+  enableBtrfs = inInitrd || inSystem || cfgScrub.enable;
 
 in
 
@@ -86,7 +85,7 @@ in
       boot.initrd.systemd.initrdBin = [ pkgs.btrfs-progs ];
     })
 
-    (lib.mkIf enableAutoScrub {
+    (lib.mkIf cfgScrub.enable {
       assertions = [
         {
           assertion = cfgScrub.enable -> (cfgScrub.fileSystems != [ ]);
