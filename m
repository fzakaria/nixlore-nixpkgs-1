From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rustic: init module
Date: Tue, 14 Jan 2025 16:21:35 +0000
Message-ID: <372935.rc1915172261@nixpkgs.nixlore.dev>
In-Reply-To: <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
References: <372935@nixpkgs.nixlore.dev> <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372935#discussion_r1915172261
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,444 @@
> [...]
> +          ${systemctl} start --no-block rustic-postgres-db-${k}@{}.service
> +      ''
> +    else
> +      pkgs.writeScript "rustic-backup-${k}" ''
> +        #!${pkgs.bash}/bin/bash
> +        set -euo pipefail
> +
> +        TZ="" ${cfg.package}/bin/rustic backup${ifFilesArgs + ifCommandArgs + genericArgs + pipeJsonIntoCmd}

Why clear TZ?
