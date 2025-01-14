From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 22:32:48 +0000
Message-ID: <373042.rc1915700258@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1915190146@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1915190146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915700258
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +          ${systemctl} start --no-block rustic-postgres-db-${k}@{}.service
> +      ''
> +    else
> +      pkgs.writeScript "rustic-backup-${k}" ''
> +        #!${pkgs.bash}/bin/bash
> +        set -euo pipefail
> +
> +        TZ="" ${cfg.package}/bin/rustic backup${ifFilesArgs + ifCommandArgs + genericArgs + pipeJsonIntoCmd}

This is required for the JSON output to be relatively easily parsable: otherwise, the dates in the JSON output are given in a TZ-local timezone, and makes parsing unbelievably hard.

Thinking more about it, maybe it'd make sense to add that only when `pipeJsonInto` is non-empty?
