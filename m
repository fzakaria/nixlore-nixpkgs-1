From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Wed, 05 Jun 2024 07:24:10 +0000
Message-ID: <315095.rc1627138183@nixpkgs.nixlore.dev>
In-Reply-To: <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1627138183
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +      )
> +    '';
> +  };
> +
> +# By default, create one test per postgresql version
> +in if postgresql == null then builtins.listToAttrs (map makeTestAttribute (builtins.attrNames (import ../../pkgs/servers/sql/postgresql pkgs)))
> +# but if postgresql is set, we're being made as a passthru test for a specific postgres + wal2json version, just run one
> +else makePostgresqlWal2jsonTest "postgresql" postgresql

```suggestion
else makePostgresqlWal2jsonTest postgresql
```

left-over which makes `nix-build -A postgresql.pkgs.wal2json.tests.wal2json` break.

Something is still strange, though:
- When I try to build `postgresql.pkgs.wal2json.tests.wal2json` it builds and runs the test.
- When I try to build `postgresql.pkgs.wal2json.tests` it seems to be a no-op.

Of course the latter is what you'd do. And it works for the postgresql package and other extensions, too. Why not here? What's the difference?
