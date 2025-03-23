From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql.pg_config: add check to confirm output is correct
Date: Sun, 23 Mar 2025 17:12:55 +0000
Message-ID: <392418.rc2009169425@nixpkgs.nixlore.dev>
In-Reply-To: <392418.patch.6db5dcc01347@nixpkgs.nixlore.dev>
References: <392418@nixpkgs.nixlore.dev> <392418.patch.6db5dcc01347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392418#discussion_r2009169425
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.nix b/pkgs/servers/sql/postgresql/pg_config.nix
> @@ -15,4 +17,11 @@ replaceVarsWith {
>      inherit runtimeShell;
>      postgresql-dev = lib.getDev finalPackage;
>    };
> +  nativeCheckInputs = [
> +    diffutils
> +  ];
> +  # This condition matches with the one in generic.nix, where pg_config.expected is created.
> +  postCheck = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Hm, this condition won't work, because `pg_config` itself is not actually cross-compiled. So with this, building it on FreeBSD (cross) right now fails. So we might just turn it into a bash "if expected file exists" thing...
