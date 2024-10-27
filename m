From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: plugin pg_embedding is no longer maintained
Date: Sun, 27 Oct 2024 15:36:57 +0000
Message-ID: <351306.rc1818126072@nixpkgs.nixlore.dev>
In-Reply-To: <351306.rc1818086818@nixpkgs.nixlore.dev>
References: <351306@nixpkgs.nixlore.dev> <351306.rc1818086818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351306#discussion_r1818126072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
> @@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ivan ];
>      platforms = postgresql.meta.platforms;
>      license = licenses.asl20;
> +    knownVulnerabilities = [ "As of Sept 29, 2023, the authors have abandoned the project and strongly encourage using pgvector, which is faster, has more functionality, and is actively maintained: check out the author's instructions to migrate at https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector" ];

> Eh, that's one of the cases where the RFC127 problems infrastructure would be super-useful.

Agreed.

> What prevents us from removing the package entirely though? If it's dead and there's a documented migration path. If people need more time for updating, they can still pull in the extension from an older nixpkgs and override it to build against a newer postgresql.

Right. What about this in `.../ext/default.nix` instead, then?

```nix
pg_embedding = throw "As of Sept 29, 2023, the authors have abandoned the project and strongly encourage using pgvector, which is faster, has more functionality, and is actively maintained: check out the author's instructions to migrate at https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector";
```

Or would you just remove it without that?

In any case, we'd have to wait until 24.11 is branched off.
