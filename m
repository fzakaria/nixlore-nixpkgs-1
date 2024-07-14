From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: assert valid backupDir path
Date: Sun, 14 Jul 2024 17:53:36 +0000
Message-ID: <325861.c2227427786@nixpkgs.nixlore.dev>
In-Reply-To: <325861@nixpkgs.nixlore.dev>
References: <325861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325861#issuecomment-2227427786
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we should exlude that it is the same directory. Any arbitrary subdir should work though.

Doing it this way might introduce unwanted edge cases:

- What if users choose `/var/lib/vaultwarden/tmp/backups`?
- What if a future Vaultwarden version creates a new file/directory with the same name as a backup directory?

Additionally, this would make the backup script quite a bit more complex, as a simple "copy everything except *.db" expression would now include a conditional (Is the backup directory inside `DATA_FOLDER`?) and a variable (`BACKUP_FOLDER`, but without the `DATA_FOLDER` prefix). I would argue it would be more beneficial to keep the backup script simple (and reliable!) and just limit the scope of what backup locations are allowed.
