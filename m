From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 26 Sep 2024 21:33:45 +0000
Message-ID: <278704.rc1777756531@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1777756531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +    echo "Nextcloud Version: ${cfg.package.version}" >> $1/nextcloud-backup/metadata.txt
> +    echo "Backup Format Version: 1" >> $1/nextcloud-backup/metadata.txt
> +    echo "Database Type: ${cfg.config.dbtype}" >> $1/nextcloud-backup/metadata.txt
> +    ${checkBackup}
> +    echo "Nextcloud backup completed."
> +  '';
> +  restoreScript = pkgs.writeScriptBin "nextcloud-restore" ''
> +    #! ${pkgs.runtimeShell}

```suggestion
  restoreScript = pkgs.writeShellScriptBin "nextcloud-restore" ''
```
