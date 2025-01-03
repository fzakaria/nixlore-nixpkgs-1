From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: fix issue with the 'rm' command for new instances
Date: Fri, 03 Jan 2025 10:50:53 +0000
Message-ID: <334200.rc1901670629@nixpkgs.nixlore.dev>
In-Reply-To: <334200.patch.d62f5eedb22b@nixpkgs.nixlore.dev>
References: <334200@nixpkgs.nixlore.dev> <334200.patch.d62f5eedb22b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334200#discussion_r1901670629
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -382,8 +382,8 @@ in
>                ${lib.optionalString (backup.backupCleanupCommand != null) ''
>                  ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
>                ''}
> -              ${lib.optionalString doBackup ''
> -                rm ${filesFromTmpFile}
> +              ${optionalString doBackup ''

```suggestion
              ${lib.optionalString doBackup ''
```
