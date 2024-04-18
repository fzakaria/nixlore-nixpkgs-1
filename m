From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: add option to enable each FS
Date: Thu, 18 Apr 2024 18:50:12 +0000
Message-ID: <305121.patch.ce8b8eec7d3a@nixpkgs.nixlore.dev>
In-Reply-To: <305121@nixpkgs.nixlore.dev>
References: <305121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305121/commits/ce8b8eec7d3a24fd7ea11540d9a822f328f85007
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index b8afe231dd2e..7c1bbb1ca320 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -11,7 +11,10 @@ let
   isNonEmpty = s: (builtins.match "[ \t\n]*" s) == null;
   nonEmptyStr = addCheckDesc "non-empty" types.str isNonEmpty;
 
-  fileSystems' = toposort fsBefore (attrValues config.fileSystems);
+  enabledFileSystems = lib.filterAttrs (n: v: v.enable) config.fileSystems;
+  enabledSpecialFileSystems = lib.filterAttrs (n: v: v.enable) config.specialFileSystems;
+
+  fileSystems' = toposort fsBefore (attrValues enabledFileSystems);
 
   fileSystems = if fileSystems' ? result
                 then # use topologically sorted fileSystems everywhere
@@ -20,7 +23,7 @@ let
                      # but we fall back to the original order
                      # anyway so that other modules could check
                      # their assertions too
-                     (attrValues config.fileSystems);
+                     (attrValues enabledFileSystems);
 
   specialFSTypes = [ "proc" "sysfs" "tmpfs" "ramfs" "devtmpfs" "devpts" ];
 
@@ -30,6 +33,15 @@ let
   coreFileSystemOpts = { name, config, ... }: {
 
     options = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether this file system mount should be generated.  This
+          option allows specific file system mounts to be disabled.
+        '';
+      };
+
       mountPoint = mkOption {
         example = "/mnt/usb";
         type = nonEmptyWithoutTrailingSlash;
@@ -268,7 +280,7 @@ in
 
     # Export for use in other modules
     system.build.fileSystems = fileSystems;
-    system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (attrValues config.boot.specialFileSystems)).result;
+    system.build.earlyMountScript = makeSpecialMounts (toposort fsBefore (attrValues enabledSpecialFileSystems)).result;
 
     boot.supportedFilesystems = map (fs: fs.fsType) fileSystems;
 
