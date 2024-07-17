From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 16:53:04 +0000
Message-ID: <327966.rc1681382465@nixpkgs.nixlore.dev>
In-Reply-To: <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681382465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -631,6 +744,48 @@ in
> [...]
> +        text = ''
> +          previousPgDetect() {
> +            echo "Trying to detect prevoius PostgreSQL installation, because 'current' symlink does not exist in 'config.services.postgresql.databaseDir'."
> +
> +            if [[ ! -x /run/current-system/sw/bin/systemctl ]]; then
> +              echo "systemctl binary is missing or is not executable. This is ok on fresh deployments. Not running previous PostgreSQL installation detection."
> +              return
> +            fi

```suggestion
```
That will probably never happen unless things are majorly broken.
If we want to go sure, just add it to PATH.
