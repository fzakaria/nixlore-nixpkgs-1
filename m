From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: run wrappers as correct user
Date: Mon, 15 Jan 2024 17:41:52 +0000
Message-ID: <281187.patch.19715eb18e82@nixpkgs.nixlore.dev>
In-Reply-To: <281187@nixpkgs.nixlore.dev>
References: <281187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281187/commits/19715eb18e82feb8f1b7bf512926e32d0913450f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/280947
---
 nixos/modules/services/backup/restic.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index b222dd952d15..c28a873045d0 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -378,19 +378,23 @@ in
     # generate wrapper scripts, as described in the createWrapper option
     environment.systemPackages = lib.mapAttrsToList (name: backup: let
       extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+      envVars = lib.filterAttrs (n: v: v != null && n != "PATH") config.systemd.services."restic-backups-${name}".environment;
       resticCmd = "${backup.package}/bin/restic${extraOptions}";
     in pkgs.writeShellScriptBin "restic-${name}" ''
       set -a  # automatically export variables
       ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
       # set same environment variables as the systemd service
-      ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
-        (lib.filterAttrs (n: v: v != null && n != "PATH"))
+      ${lib.pipe envVars [
         (lib.mapAttrsToList (n: v: "${n}=${v}"))
         (lib.concatStringsSep "\n")
       ]}
       PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
 
-      exec ${resticCmd} $@
+      sudo=exec
+      ${lib.optionalString (config.security.sudo.enable && backup.user != "root") ''
+        sudo='exec /run/wrappers/bin/sudo -u ${backup.user} --preserve-env=${lib.concatStringsSep "," ((lib.attrNames envVars) ++ [ "PATH" ])}'
+      ''}
+      $sudo ${resticCmd} $@
     '') (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
   };
 }
