From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Fri, 31 Jan 2025 11:14:09 +0000
Message-ID: <377938.rc1937067066@nixpkgs.nixlore.dev>
In-Reply-To: <377938.rc1937056263@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.rc1937056263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1937067066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lacanoid";
> +    repo = "pgddl";
> +    tag = finalAttrs.version;
> +    hash = "sha256-W3G6TGtkj+zXXdGZZR0bmZhsLuFJvuGTlDoo8kL8sf0=";
> +  };
> +
> +  buildInputs = [ perl ];

> `buildPostgresqlExtension` only sets it into `buildInputs` because most extensions link against it, but here we run `pg_config` on build-time.

Hm, this seems like an oversight in `buildPostgresqlExtension`. All extensions built that way are expected to call `pg_config` at build-time. We should add it to `nativeBuildInputs` there, too.
