From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Thu, 11 Jun 2026 05:05:39 +0000
Message-ID: <368234.rc3393397539@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r3393397539
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -420,85 +431,89 @@ in
> [...]
> -              ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
> -            ''}
> -            ${lib.optionalString fileBackup ''
> -              rm -f ${filesFromTmpFile}
> -            ''}
> -          '';
> -        }
> +          (lib.optionalAttrs (backup.initialize || doBackup || backup.backupPrepareCommand != null) {

```suggestion
          (lib.mkIf (backup.initialize || doBackup || backup.backupPrepareCommand != null) {
```
