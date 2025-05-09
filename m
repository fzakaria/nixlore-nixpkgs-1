From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zammad: upstream backup/restore scripts not included
Date: Fri, 09 May 2025 20:46:01 +0000
Message-ID: <405490.c2867842391@nixpkgs.nixlore.dev>
In-Reply-To: <405490@nixpkgs.nixlore.dev>
References: <405490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405490#issuecomment-2867842391
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backup scripts are supposed to be used in a writable directory (the `config` file is right next to the script itself): https://docs.zammad.org/en/latest/appendix/backup-and-restore/configuration.html

At first I thought that means I need to copy the scripts from the nix store to a custom directory, but then I realized that the script requires being located in a `contrib/backup` subdirectory of the directory that contains `config/database.yml`, which is `/var/lib/zammad` on NixOS.

I then discovered that the script was present in `/var/lib/zammad/contrib/backup`, so perhaps I should have just looked there all along?

Anyway, I copied the `config` from my Debian VM:
```
cat > config <<'EOT'
#!/usr/bin/env bash
#
# zammad backup script config
#
# Learn more about the options below at
# https://docs.zammad.org/en/latest/appendix/backup-and-restore/configuration.html

BACKUP_DIR='/var/pgdump/zammad_backup'
HOLD_DAYS='10'
FULL_FS_DUMP='yes'
DEBUG='no'
EOT
```
…and gave the script a try, but:
```
root@zammadn /var/lib/zammad/contrib/backup % ./zammad_restore.sh 

# Zammad restore started - Fr 9. Mai 22:42:40 CEST 2025!

The restore will delete your current database! 
Be sure to have a backup available! 

Please ensure to have twice the storage of the uncompressed backup size! 


Note that the restoration USUALLY requires root permissions as services are stopped! 


Enter 'yes' if you want to proceed!
Restore?: yes
# ERROR - Found an empty database password ...
# - This may be intended or not, however - this script does not support this.
# - If you don't know how to continue, consult https://docs.zammad.org/en/latest/appendix/backup-and-restore/index.html

root@zammadn /var/lib/zammad/contrib/backup % cat ../../config/database.yml  
production:
  adapter: postgresql
  database: zammad
  encoding: utf8
  host: /run/postgresql
  pool: 50
  timeout: 5000
  username: zammad
```
