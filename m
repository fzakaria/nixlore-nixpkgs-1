From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgx_ulid: init at 0.1.5
Date: Fri, 27 Sep 2024 18:25:14 +0000
Message-ID: <312398.rc1778997931@nixpkgs.nixlore.dev>
In-Reply-To: <312398.patch.89b216d36fa3@nixpkgs.nixlore.dev>
References: <312398@nixpkgs.nixlore.dev> <312398.patch.89b216d36fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312398#discussion_r1778997931
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  # Tests try to write to the nix store.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A PostgreSQL extension to support ULID";

There was a PR a while ago to remove all articles at the beginning of descriptions, so:

```suggestion
    description = "PostgreSQL extension to support ULID";
```
