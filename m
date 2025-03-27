From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Thu, 27 Mar 2025 11:27:59 +0000
Message-ID: <393689.rc2016310585@nixpkgs.nixlore.dev>
In-Reply-To: <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev> <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#discussion_r2016310585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +          BEGIN
> +          ${genCheck 1 [ 1 2 3 ] 1}
> +          ${genCheck 2 [ 1 2 3 ] 2}
> +          END;
> +        $$
> +        LANGUAGE PLPGSQL;
> +
> +        SELECT check_euclidean_distance();

This could be a [`DO` block](https://www.postgresql.org/docs/current/sql-do.html).
