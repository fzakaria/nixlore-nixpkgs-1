From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 12:52:28 +0000
Message-ID: <386878.rc1986315393@nixpkgs.nixlore.dev>
In-Reply-To: <386878.patch.d05109e1ec29@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.patch.d05109e1ec29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986315393
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
> @@ -0,0 +1,73 @@
> [...]
> +        GRANT CREATE ON SCHEMA public TO openbaouser;
> +      '';
> +    };
> +
> +  testScript = ''
> +    secretConfig = """
> +        storage "postgresql" {
> +          connection_url = "postgres://openbaouser:thisisthepass@localhost/postgres?sslmode=disable"

Can we make use of postgres peer auth? That would remove the need to setup a postgres user password and allow use to use the normal [`services.postgresql.ensureDatabases`](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=services.postgresql) and [`services.postgresql.ensureUsers.*.ensureDBOwnership`](https://search.nixos.org/options?channel=24.11&size=50&sort=relevance&type=packages&query=services.postgresql) options.
