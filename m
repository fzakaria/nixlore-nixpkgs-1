From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: escape variables in wrapper script
Date: Sun, 06 Apr 2025 17:45:13 +0000
Message-ID: <395005.rc2030215507@nixpkgs.nixlore.dev>
In-Reply-To: <395005.rc2030205850@nixpkgs.nixlore.dev>
References: <395005@nixpkgs.nixlore.dev> <395005.rc2030205850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395005#discussion_r2030215507
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -465,7 +465,7 @@ in
>          # set same environment variables as the systemd service
>          ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
>            (lib.filterAttrs (n: v: v != null && n != "PATH"))
> -          (lib.mapAttrsToList (n: v: "${n}=${v}"))
> +          (lib.mapAttrsToList (n: v: lib.toShellVar n "${v}"))
>            (lib.concatStringsSep "\n")

See <https://github.com/NixOS/nixpkgs/pull/395005#discussion_r2023391417> above.
