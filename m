From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:53:14 +0000
Message-ID: <327966.rc1681468300@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681382465@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681382465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681468300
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

If you remove it, you'll get this:
```
vm-test-run-postgresql-upgrade> machine # running activation script...
vm-test-run-postgresql-upgrade> machine # setting up /etc...
vm-test-run-postgresql-upgrade> machine # Trying to detect prevoius PostgreSQL installation, because 'current' symlink does not exist in 'config.services.postgresql.databaseDir'.
vm-test-run-postgresql-upgrade> machine # /nix/store/s2wylhnw3c6ayyjagdmjgf9afh9sazdz-nixos-system-machine-test/activate: line 75: /run/current-system/sw/bin/systemctl: No such file or directory
vm-test-run-postgresql-upgrade> machine # Cannot load old PostgreSQL Environment from systemctl.
```
but the `|| true` on the next line will catch it.

So this only provides nicer message currently
