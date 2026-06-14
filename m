From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sun, 14 Jun 2026 21:16:07 +0000
Message-ID: <368234.rc3410264148@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r3410264148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -420,85 +431,89 @@ in
> [...]
> +                ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
> +              ''}
> +              ${lib.optionalString fileBackup ''
> +                rm -f ${filesFromTmpFile}
> +              ''}
> +            '';
> +          })
> +          (lib.mkIf (backup.unitConfig != null) backup.unitConfig)

```suggestion
          backup.unitConfig
```
