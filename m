From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: append PATH in wrappers instead of overwriting
Date: Tue, 12 Dec 2023 22:13:08 +0000
Message-ID: <273834.rc1424630911@nixpkgs.nixlore.dev>
In-Reply-To: <273834.patch.be0a6b0dd6b7@nixpkgs.nixlore.dev>
References: <273834@nixpkgs.nixlore.dev> <273834.patch.be0a6b0dd6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273834#discussion_r1424630911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -384,10 +384,11 @@ in
> [...]
>        # set same environment variables as the systemd service
>        ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
> -        (lib.filterAttrs (_: v: v != null))
> +        (lib.filterAttrs (n: v: v != null && n != "PATH"))
>          (lib.mapAttrsToList (n: v: "${n}=${v}"))
>          (lib.concatStringsSep "\n")
>        ]}
> +      PATH=$PATH:${config.systemd.services."restic-backups-${name}".environment.PATH}

Shouldn't we prepend to prioritize executables from the systems unit? Otherwise LGTM
