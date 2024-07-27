From: "illode" <illode@illode.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/zfs: add option to import extra pools during stage 1
Date: Sat, 27 Jul 2024 00:48:49 +0000
Message-ID: <330302.patch.964dbdd6585a@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302/commits/964dbdd6585aef84ecd35e92367411a59c82e46b
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Datasets in the existing `boot.zfs.extraPools` option are imported too
late to be decrypted over the stage 1 SSH server without hacky workarounds.

See https://github.com/NixOS/nixpkgs/issues/291223
---
 nixos/modules/tasks/filesystems/zfs.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 7861a4b946b4..1107ecbccc34 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -38,6 +38,8 @@ let
 
   rootPools = unique (map fsToPool (filter fsNeededForBoot zfsFilesystems));
 
+  earlyPools = unique ((config.boot.initrd.zfs.extraPools) ++ rootPools);
+
   dataPools = unique (filter (pool: !(elem pool rootPools)) allPools);
 
   snapshotNames = [ "frequent" "hourly" "daily" "weekly" "monthly" ];
@@ -216,6 +218,23 @@ in
   ###### interface
 
   options = {
+    boot.initrd.zfs = {
+      extraPools = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = [ "encrypted_data" ];
+        description = ''
+          Name or GUID of extra ZFS pools that you wish to import during boot stage 1.
+
+          Most setups should use {option}`boot.zfs.extraPools` to import extra pools during
+          stage 2 instead. The root pool(s) do not need to be listed here, as they are
+          automatically imported based on NixOS's {option}`fileSystems` options.
+
+          This option is needed when encrypted pools will be unlocked over SSH as the
+          SSH server in {option}`boot.initrd.network.ssh` only runs during stage 1.
+        '';
+      };
+    };
     boot.zfs = {
       package = mkOption {
         type = types.package;
@@ -639,7 +658,7 @@ in
               else concatMapStrings (fs: ''
                 zfs load-key -- ${escapeShellArg fs}
               '') (filter (x: datasetToPool x == pool) cfgZfs.requestEncryptionCredentials)}
-        '') rootPools)));
+        '') earlyPools)));
 
         # Systemd in stage 1
         systemd = mkIf config.boot.initrd.systemd.enable {
@@ -649,7 +668,7 @@ in
             systemd = config.boot.initrd.systemd.package;
             force = cfgZfs.forceImportRoot;
             prefix = "/sysroot";
-          }) rootPools);
+          }) earlyPools);
           targets.zfs-import.wantedBy = [ "zfs.target" ];
           targets.zfs.wantedBy = [ "initrd.target" ];
           extraBin = {
