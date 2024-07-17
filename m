From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 16:59:51 +0000
Message-ID: <327966.rc1681390860@nixpkgs.nixlore.dev>
In-Reply-To: <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681390860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -59,6 +59,32 @@ let
> [...]
> +        echo "Previous major version matches the current one. No upgrade necessary"
> +        exit 0
> +      fi
> +
> +      pushd "${cfg.dataDir}"
> +      ${postgresql}/bin/pg_upgrade ${lib.cli.toGNUCommandLineShell { } args} ${lib.escapeShellArgs cfg.upgrade.extraArgs}
> +      popd
> +      touch "${cfg.dataDir}/.post_upgrade"

```suggestion
      touch .post_upgrade
```
