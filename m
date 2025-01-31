From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Fri, 31 Jan 2025 11:04:17 +0000
Message-ID: <377938.rc1937056263@nixpkgs.nixlore.dev>
In-Reply-To: <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.patch.398000e62d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1937056263
X-GitHub-Login: Ma27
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

I think this belongs to `nativeBuildInputs`: short version, dependencies that get executed during the nix-build belong to `nativeBUildInputs`, dependencies that are used at runtime belong to `buildInputs`. This distinction is relevant for cross builds[1].

Given that the perl scripts are apparently executed during the build (and you correctly used `patchShebangs --build`), this should be changed here. Also, `postgresql` belongs to `nativeBuildInputs`: `buildPostgresqlExtension` only sets it into `buildInputs` because most extensions link against it, but here we run `pg_config` on build-time.

You can test those things with `strictDeps = true;` for correctness btw. Might be reasonable to also set it here unless I'm missing something.
