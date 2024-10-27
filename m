From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: plugin pg_embedding is no longer maintained
Date: Sun, 27 Oct 2024 16:47:48 +0000
Message-ID: <351306.rc1818139478@nixpkgs.nixlore.dev>
In-Reply-To: <351306.rc1818086818@nixpkgs.nixlore.dev>
References: <351306@nixpkgs.nixlore.dev> <351306.rc1818086818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351306#discussion_r1818139478
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
> @@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ivan ];
>      platforms = postgresql.meta.platforms;
>      license = licenses.asl20;
> +    knownVulnerabilities = [ "As of Sept 29, 2023, the authors have abandoned the project and strongly encourage using pgvector, which is faster, has more functionality, and is actively maintained: check out the author's instructions to migrate at https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector" ];

I think kill after branch off is best. We at least get people to be aware of the alternative listed in the known vulnerabilities list in 24.11. The following release would remove it with a throw in the aliases to recommend the alternative package.
