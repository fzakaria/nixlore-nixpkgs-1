From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.5 -> 1.31.0
Date: Tue, 09 Jul 2024 14:07:12 +0000
Message-ID: <325711.c2217840426@nixpkgs.nixlore.dev>
In-Reply-To: <325711@nixpkgs.nixlore.dev>
References: <325711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325711#issuecomment-2217840426
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The backup test fails. Is
> 
> ```
> cp: cannot copy a directory, '/var/lib/vaultwarden/backups', into itself, '/var/lib/vaultwarden/backups/backups'
> ```
> 
> expected? It also occurs when I run the test on master but the test doesn't fail.

This was caused by #318933. For some reason the backup test has its backup directory set to `/var/lib/vaultwarden` which is now also the default directory for `stateVersion` >= 24.11. This should only affect the test unless people changed the default `/var/backup/vaultwarden` path.
