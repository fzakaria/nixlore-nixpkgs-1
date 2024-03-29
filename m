From: "Silence Tai" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/extfs: fix `fsPackages` and `availableKernelModules`
Date: Fri, 29 Mar 2024 08:47:20 +0000
Message-ID: <299930.patch.87d3089a81e4@nixpkgs.nixlore.dev>
In-Reply-To: <299930@nixpkgs.nixlore.dev>
References: <299930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299930/commits/87d3089a81e438bf6836e02b2e494b32c6d8e1a3
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/ext.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/ext.nix b/nixos/modules/tasks/filesystems/ext.nix
index 165fe9474c3e..24a3b99e79d0 100644
--- a/nixos/modules/tasks/filesystems/ext.nix
+++ b/nixos/modules/tasks/filesystems/ext.nix
@@ -12,10 +12,10 @@ in
 {
   config = {
 
-    system.fsPackages = lib.mkIf (config.boot.initrd.systemd.enable -> (inInitrd || inSystem)) [ pkgs.e2fsprogs ];
+    system.fsPackages = lib.mkIf ((inInitrd || inSystem) && !config.boot.initrd.systemd.enable) [ pkgs.e2fsprogs ];
 
     # As of kernel 4.3, there is no separate ext3 driver (they're also handled by ext4.ko)
-    boot.initrd.availableKernelModules = lib.mkIf (config.boot.initrd.systemd.enable -> inInitrd) [ "ext2" "ext4" ];
+    boot.initrd.availableKernelModules = lib.mkIf (inInitrd && !config.boot.initrd.systemd.enable) [ "ext2" "ext4" ];
 
     boot.initrd.extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
       ''
