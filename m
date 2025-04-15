From: "rowan amber-jones" <roarch@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] small refactor
Date: Tue, 15 Apr 2025 13:49:40 +0000
Message-ID: <398871.patch.3bfb59ae8e4c@nixpkgs.nixlore.dev>
In-Reply-To: <398871@nixpkgs.nixlore.dev>
References: <398871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398871/commits/3bfb59ae8e4c5669b63fa706e599aba46694c6b4
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index ceb7789f8861..470fbcd1c906 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -11,7 +11,7 @@ let
   inherit (config.services.restic) backups;
 in
 {
-  options.services.restic.backups = lib.mkOption {
+  backups = lib.mkOption {
     description = ''
       Periodic backups to create with Restic.
     '';
@@ -252,7 +252,7 @@ in
 
             runCheck = lib.mkOption {
               type = lib.types.bool;
-              default = builtins.length config.services.restic.backups.${name}.checkOpts > 0;
+              default = builtins.length backups.${name}.checkOpts > 0;
               defaultText = lib.literalExpression ''builtins.length config.services.backups.${name}.checkOpts > 0'';
               description = "Whether to run the `check` command with the provided `checkOpts` options.";
               example = true;
@@ -494,14 +494,14 @@ in
           '';
         }
       )
-    ) config.services.restic.backups;
+    ) backups;
     systemd.timers = lib.mapAttrs' (
       name: backup:
       lib.nameValuePair "restic-backups-${name}" {
         wantedBy = [ "timers.target" ];
         inherit (backup) timerConfig;
       }
-    ) (lib.filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
+    ) (lib.filterAttrs (_: backup: backup.timerConfig != null) backups);
 
     # generate wrapper scripts, as described in the createWrapper option
     environment.systemPackages = lib.mapAttrsToList (
@@ -523,6 +523,6 @@ in
 
         exec ${resticCmd} "$@"
       ''
-    ) (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
+    ) (lib.filterAttrs (_: v: v.createWrapper) backups);
   };
 }
