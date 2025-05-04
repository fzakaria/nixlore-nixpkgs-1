From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 10:43:15 +0000
Message-ID: <404027.rc2072582234@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072582234
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +}:
> +
> +let
> +  postgresqlPy = postgresql.override { pythonSupport = true; python3 = python3;};
> +in
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "omnigres";
> +  version = "74ab3167d32e47fec790bb54a979780f7f9f1a28";

If you're pulling a revision from GitHub, then the version should be `x.y.z-unstable-yyyy-mm-dd`. Put the revision into `src.rev` instead.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning for details.
