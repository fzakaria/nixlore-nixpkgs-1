From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Thu, 11 Jun 2026 05:06:48 +0000
Message-ID: <368234.rc3393401361@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r3393401361
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -420,85 +431,89 @@ in
> [...]
> +                cat ${pkgs.writeText "staticPaths" (lib.concatLines backup.paths)} >> ${filesFromTmpFile}
> +              ''}
> +              ${lib.optionalString (backup.dynamicFilesFrom != null) ''
> +                ${pkgs.writeScript "dynamicFilesFromScript" backup.dynamicFilesFrom} >> ${filesFromTmpFile}
> +              ''}
> +            '';
> +          })
> +          (lib.optionalAttrs (doBackup || backup.backupCleanupCommand != null) {

```suggestion
          (lib.mkIf (doBackup || backup.backupCleanupCommand != null) {
```
