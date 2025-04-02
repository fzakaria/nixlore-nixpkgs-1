From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: escape variables in wrapper script
Date: Wed, 02 Apr 2025 09:59:57 +0000
Message-ID: <395005.rc2024507721@nixpkgs.nixlore.dev>
In-Reply-To: <395005.rc2023000008@nixpkgs.nixlore.dev>
References: <395005@nixpkgs.nixlore.dev> <395005.rc2023000008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395005#discussion_r2024507721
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
> +          (lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg "${v}"}"))
>            (lib.concatStringsSep "\n")

I wonder if `n: v: lib.toShellVar n (toString v)` might be slightly more efficient, but I think that your solution is acceptable.

Proper escaping is often neglected in nixpkgs and I appreciate your PR.
