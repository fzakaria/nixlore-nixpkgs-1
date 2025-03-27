From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Thu, 27 Mar 2025 11:29:54 +0000
Message-ID: <393689.rc2016316231@nixpkgs.nixlore.dev>
In-Reply-To: <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev> <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#discussion_r2016316231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      "vectorscale"
> +    ];
> +
> +    inherit postgresql;
> +
> +    passthru.tests.extension = postgresqlTestExtension {
> +      inherit finalPackage;
> +      withPackages = [ "pgvector" ];

See https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2011048038 for a discussion about dependencies between PG extensions. It would be good to introduce something that doesn't require adding the right extensions all the time.

(not required for this PR, just a note)
