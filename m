From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 09:55:20 +0000
Message-ID: <373042.rc1919848547@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919726139@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919726139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1919848547
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +      let
> +        systemctl = "${config.systemd.package}/bin/systemctl";
> +      in
> +      pkgs.writeScript "rustic-postgres-starter-${k}" ''
> +        #!${pkgs.bash}/bin/bash
> +        set -euo pipefail
> +
> +        ${systemctl} start --no-block rustic-postgres-globals-${k}.service

For the "give less permissions" part, I think I answered above.

For `Wants` here, the only reason I did it this way here is for consistency with the rest of the `rustic-postgres-db-${k}@$db.service` deps — this way all the "deps" of `rustic-backup-${k}` are handled in the same way.

Do you think it'd be better to handle the only static dep with `Wants`? If yes I'll be happy to switch to it!
