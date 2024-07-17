From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:30:19 +0000
Message-ID: <327966.rc1681437343@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681382465@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681382465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681437343
X-GitHub-Login: tm-drtina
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

I've added that after a failure in a test, which runs from a clean state. But I've fixed some things later, so might not be needed afetr all. Will check
