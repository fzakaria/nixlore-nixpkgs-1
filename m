From: "Vladimir Pouzanov" <farcaller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services/backup/restic: add setting privateTmp
Date: Fri, 14 Jun 2024 13:29:05 +0000
Message-ID: <319824.patch.54d4c770a3ba@nixpkgs.nixlore.dev>
In-Reply-To: <319824@nixpkgs.nixlore.dev>
References: <319824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319824/commits/54d4c770a3ba4b212a98d8703feeb207bcb54e5a
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a privateTmp setting copied over from a similar one in the borgbackup module. This allows to disable PrivateTmp (which implies PrivateMounts), and allows e.g. mounting and unmounting snapshots in the preStart/postStop scripts.
---
 nixos/modules/services/backup/restic.nix | 61 +++++++++++++++---------
 1 file changed, 38 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 8be2649189b9..af30325fc738 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -263,6 +263,15 @@ in
             having to manually specify most options.
           '';
         };
+
+        privateTmp = mkOption {
+          type = types.bool;
+          description = ''
+            Set the `PrivateTmp` option for the systemd-service. Set to false if
+            you need sockets or other files from global /tmp.
+          '';
+          default = true;
+        };
       };
     }));
     default = { };
@@ -290,24 +299,26 @@ in
   };
 
   config = {
-    assertions = mapAttrsToList (n: v: {
-      assertion = (v.repository == null) != (v.repositoryFile == null);
-      message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";
-    }) config.services.restic.backups;
+    assertions = mapAttrsToList
+      (n: v: {
+        assertion = (v.repository == null) != (v.repositoryFile == null);
+        message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";
+      })
+      config.services.restic.backups;
     systemd.services =
       mapAttrs'
         (name: backup:
           let
             extraOptions = concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
             resticCmd = "${backup.package}/bin/restic${extraOptions}";
-            excludeFlags = optional (backup.exclude != []) "--exclude-file=${pkgs.writeText "exclude-patterns" (concatStringsSep "\n" backup.exclude)}";
+            excludeFlags = optional (backup.exclude != [ ]) "--exclude-file=${pkgs.writeText "exclude-patterns" (concatStringsSep "\n" backup.exclude)}";
             filesFromTmpFile = "/run/restic-backups-${name}/includes";
-            doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
+            doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != [ ]);
             pruneCmd = optionals (builtins.length backup.pruneOpts > 0) [
               (resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts))
             ];
             checkCmd = optionals backup.runCheck [
-                (resticCmd + " check " + (concatStringsSep " " backup.checkOpts))
+              (resticCmd + " check " + (concatStringsSep " " backup.checkOpts))
             ];
             # Helper functions for rclone remotes
             rcloneRemoteName = builtins.elemAt (splitString ":" backup.repository) 1;
@@ -345,7 +356,7 @@ in
               RuntimeDirectory = "restic-backups-${name}";
               CacheDirectory = "restic-backups-${name}";
               CacheDirectoryMode = "0700";
-              PrivateTmp = true;
+              PrivateTmp = backup.privateTmp;
             } // optionalAttrs (backup.environmentFile != null) {
               EnvironmentFile = backup.environmentFile;
             };
@@ -385,21 +396,25 @@ in
         (filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
 
     # generate wrapper scripts, as described in the createWrapper option
-    environment.systemPackages = lib.mapAttrsToList (name: backup: let
-      extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-      resticCmd = "${backup.package}/bin/restic${extraOptions}";
-    in pkgs.writeShellScriptBin "restic-${name}" ''
-      set -a  # automatically export variables
-      ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
-      # set same environment variables as the systemd service
-      ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
-        (lib.filterAttrs (n: v: v != null && n != "PATH"))
-        (lib.mapAttrsToList (n: v: "${n}=${v}"))
-        (lib.concatStringsSep "\n")
-      ]}
-      PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
+    environment.systemPackages = lib.mapAttrsToList
+      (name: backup:
+        let
+          extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+          resticCmd = "${backup.package}/bin/restic${extraOptions}";
+        in
+        pkgs.writeShellScriptBin "restic-${name}" ''
+          set -a  # automatically export variables
+          ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
+          # set same environment variables as the systemd service
+          ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
+            (lib.filterAttrs (n: v: v != null && n != "PATH"))
+            (lib.mapAttrsToList (n: v: "${n}=${v}"))
+            (lib.concatStringsSep "\n")
+          ]}
+          PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
 
-      exec ${resticCmd} $@
-    '') (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
+          exec ${resticCmd} $@
+        '')
+      (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
   };
 }
