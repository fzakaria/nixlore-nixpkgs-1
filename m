From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs-replication: add package option
Date: Thu, 26 Dec 2024 21:55:23 +0000
Message-ID: <368420.patch.c4b251f5ccbc@nixpkgs.nixlore.dev>
In-Reply-To: <368420@nixpkgs.nixlore.dev>
References: <368420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368420/commits/c4b251f5ccbc7640c5d619fb275e71241008f87c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5f2ebf6d3350d367bc130fc53d60e8914120b1e)
---
 .../services/backup/zfs-replication.nix       | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/zfs-replication.nix b/nixos/modules/services/backup/zfs-replication.nix
index 9f048ffdfb1e..f6dc40171d1b 100644
--- a/nixos/modules/services/backup/zfs-replication.nix
+++ b/nixos/modules/services/backup/zfs-replication.nix
@@ -6,14 +6,14 @@
 }:
 let
   cfg = config.services.zfs.autoReplication;
-  recursive = lib.optionalString cfg.recursive " --recursive";
-  followDelete = lib.optionalString cfg.followDelete " --follow-delete";
 in
 {
   options = {
     services.zfs.autoReplication = {
       enable = lib.mkEnableOption "ZFS snapshot replication";
 
+      package = lib.mkPackageOption pkgs "zfs-replicate" { };
+
       followDelete = lib.mkOption {
         description = "Remove remote snapshots that don't have a local correspondent.";
         default = true;
@@ -76,7 +76,23 @@ in
         "https://github.com/alunduil/zfs-replicate"
       ];
       restartIfChanged = false;
-      serviceConfig.ExecStart = "${pkgs.zfs-replicate}/bin/zfs-replicate${recursive} -l ${lib.escapeShellArg cfg.username} -i ${lib.escapeShellArg cfg.identityFilePath}${followDelete} ${lib.escapeShellArg cfg.host} ${lib.escapeShellArg cfg.remoteFilesystem} ${lib.escapeShellArg cfg.localFilesystem}";
+      serviceConfig.ExecStart =
+        let
+          args = lib.map lib.escapeShellArg (
+            [
+              "-l"
+              cfg.username
+              "-i"
+              cfg.identityFilePath
+              cfg.host
+              cfg.remoteFilesystem
+              cfg.localFilesystem
+            ]
+            ++ (lib.optional cfg.recursive "--recursive")
+            ++ (lib.optional cfg.followDelete "--follow-delete")
+          );
+        in
+        "${lib.getExe cfg.package} ${lib.concatStringSep " " args}";
       wantedBy = [
         "zfs-snapshot-daily.service"
         "zfs-snapshot-frequent.service"
