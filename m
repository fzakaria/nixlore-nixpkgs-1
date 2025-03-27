From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgvectorscale: init at 0.7.0, buildPgrxExtension: support cargo workspaces
Date: Thu, 27 Mar 2025 11:35:04 +0000
Message-ID: <393689.rc2016325397@nixpkgs.nixlore.dev>
In-Reply-To: <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
References: <393689@nixpkgs.nixlore.dev> <393689.patch.8aedff852a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393689#discussion_r2016325397
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +            vecStr = "[${lib.concatMapStringsSep "," toString compare}]";
> +          in ''
> +            ASSERT (
> +              SELECT id
> +              FROM document_embedding
> +              WHERE ${toString expected} = (embedding <-> '${vecStr}')
> +            ) = ${toString id},
> +            'Expected vector of row with ID=${toString id} to have a euclidean distance from ${vecStr} of ${toString expected}';

Ah, pgsql's `ASSERT` is a cool idea for test expectations. I was wondering whether we should introduce support for pgTAP style expectations for `postgresqlTestExtension`, but maybe the ASSERT style is already enough (also to migrate some of the existing nixos tests).
