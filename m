From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: Add optional global read capability
Date: Thu, 11 Apr 2024 18:10:37 +0000
Message-ID: <303253.rc1561433976@nixpkgs.nixlore.dev>
In-Reply-To: <303253.patch.572e6a075363@nixpkgs.nixlore.dev>
References: <303253@nixpkgs.nixlore.dev> <303253.patch.572e6a075363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303253#discussion_r1561433976
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -287,12 +295,24 @@ in
> [...]
>        message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";
>      }) config.services.restic.backups;
> +    users.groups.restic = {};
> +    security.wrappers =
> +      mapAttrs'
> +        (name: backup: nameValuePair "restic-backups-${name}" {
> +           source = "${backup.package}/bin/restic";
> +           owner = "${backup.user}";

```suggestion
           owner = backup.user;
```
