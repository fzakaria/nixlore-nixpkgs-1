From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: escape variables in wrapper script
Date: Tue, 01 Apr 2025 17:46:54 +0000
Message-ID: <395005.rc2023391417@nixpkgs.nixlore.dev>
In-Reply-To: <395005.rc2023000008@nixpkgs.nixlore.dev>
References: <395005@nixpkgs.nixlore.dev> <395005.rc2023000008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395005#discussion_r2023391417
X-GitHub-Login: alliumm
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

I was not aware of that function. We still need something similar but that is more correct:
```
lib.pipe environment [
  (lib.filterAttrs (n: v: v != null && n != "PATH"))
  (lib.mapAttrs (_: v: "${v}"))
  (lib.toShellVars)
]
```
The value is coerced to string so paths are correctly copied to the store. `PATH` is filtered so it can be appended later and `null` is filtered because coercion will fail.
