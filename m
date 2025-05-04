From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 10:41:43 +0000
Message-ID: <404027.rc2072581989@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072581989
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +  stdenv,
> +  zlib,
> +  # Package options
> +  pg_version ? "17"
> +}:
> +
> +let
> +  postgresqlPy = postgresql.override { pythonSupport = true; python3 = python3;};

Note that python support has changed heavily in #385859. This is already available on master, so you don't need to override postgresql here at all.

Instead, if omnigres depends on PL/Python, you'll essentially have a dependency on `postgresqlPackages.plpython3`. We don't have a mechanism to put dependencies between extensions into code, but there have been discussions in https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010452374.

TLDR: `postgresqlPy` needs to go away.
