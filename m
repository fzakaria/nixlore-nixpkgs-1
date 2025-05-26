From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zammad: upstream backup/restore scripts not included
Date: Mon, 26 May 2025 19:51:27 +0000
Message-ID: <405490.c2910542657@nixpkgs.nixlore.dev>
In-Reply-To: <405490@nixpkgs.nixlore.dev>
References: <405490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405490#issuecomment-2910542657
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At first I thought that means I need to copy the scripts from the nix store to a custom directory, but then I realized that the script requires being located in a `contrib/backup` subdirectory of the directory that contains `config/database.yml`, which is `/var/lib/zammad` on NixOS.
> 
> I then discovered that the script was present in `/var/lib/zammad/contrib/backup`, so perhaps I should have just looked there all along?

Turns out with the upgrade to NixOS 25.05, the zammad package takes a different approach and the [preStart cleanup script](https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/nixos/modules/services/development/zammad.nix#L308-L315) deleted my backup script/config :)

> The backup scripts are supposed to be used in a writable directory (the `config` file is right next to the script itself): https://docs.zammad.org/en/latest/appendix/backup-and-restore/configuration.html

This approach doesn’t work well with NixOS and similar systems. Issue https://github.com/zammad/zammad/issues/5208 comes to a similar conclusion and references a different backup script in contrib/docker.

For now, I have modified contrib/docker/backup.sh to work with NixOS (without requiring to set a database password) by creating this `zkj-zammad-backup.nix`:

```nix
{ pkgs }:

# For string literal escaping rules (''${), see:
# https://nix.dev/manual/nix/2.26/language/string-literals#string-literals

# For writers.writeBashBin, see https://wiki.nixos.org/wiki/Nix-writers

pkgs.writers.writeBashBin "zkj-zammad-backup" ''

set -euo pipefail

: "''${BACKUP_DIR:=/var/pgdump/zammad_backup}"
: "''${HOLD_DAYS:=10}"
: "''${NO_FILE_BACKUP:=backup-files}"

# contrib/docker/backup.sh, adjusted for NixOS
function zammad_backup {
  TIMESTAMP="$(date +'%Y%m%d%H%M%S')"

  echo "''${TIMESTAMP} - backing up zammad..."

  # delete old backups
  if [ -d "''${BACKUP_DIR}" ] && [ -n "$(ls "''${BACKUP_DIR}")" ]; then
    find "''${BACKUP_DIR}"/*_zammad_*.gz -type f -mtime +"''${HOLD_DAYS}" -delete
  fi

  if [ "''${NO_FILE_BACKUP}" != "yes" ]; then
    # tar files
    tar -czf "''${BACKUP_DIR}"/"''${TIMESTAMP}"_zammad_files.tar.gz /var/lib/zammad
    ln -sfn ''${BACKUP_DIR}/''${TIMESTAMP}_zammad_files.tar.gz ''${BACKUP_DIR}/latest_zammad_files.tar.gz
  fi

  ${pkgs.sudo}/bin/sudo -u zammad ${pkgs.postgresql}/bin/pg_dump \
    --dbname=zammad \
    --no-privileges \
    --no-owner | ${pkgs.pigz}/bin/pigz > "''${BACKUP_DIR}"/"''${TIMESTAMP}"_zammad_db.psql.gz

  ln -sfn ''${BACKUP_DIR}/''${TIMESTAMP}_zammad_db.psql.gz ''${BACKUP_DIR}/latest_zammad_db.psql.gz

  echo "backup finished :)"
}

zammad_backup
''
```

I am including this script in my configuration.nix like so:

```diff
--- a/zammadn/configuration.nix
+++ b/zammadn/configuration.nix
@@ -10,6 +10,9 @@
   ...
 }:
 
+let
+  zkj-zammad-backup = import ./zkj-zammad-backup.nix { pkgs = pkgs; };
+in
 {
   imports = [
     (modulesPath + "/installer/scan/not-detected.nix")
@@ -29,7 +32,7 @@
     ];
 
     preBackupHooks = [
-      "/var/lib/zammad/contrib/backup/zammad_backup.sh"
+      "${zkj-zammad-backup}/bin/zkj-zammad-backup"
     ];
   };
 
@@ -59,6 +62,7 @@
   environment.systemPackages = [
     # …
     nodejs_24
+    zkj-zammad-backup
   ];
 
   services.tailscale.enable = true;

```

What would be the best approach to make such a backup mechanism available to all NixOS users? Would you be okay with including such a script?
