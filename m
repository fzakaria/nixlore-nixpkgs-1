From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sun, 23 Mar 2025 16:17:06 +0000
Message-ID: <388807.rc2009156460@nixpkgs.nixlore.dev>
In-Reply-To: <388807.rc2008805812@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev> <388807.rc2008805812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#discussion_r2009156460
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -341,21 +340,17 @@ let
> [...]
> -          # actually have it in -dev to avoid pulling in all other outputs. See the
> -          # pg_config.sh script's comments for details.
> -          moveToOutput "bin/pg_config" "$dev"
> -          install -c -m 755 "${pg_config}"/bin/pg_config "$out/bin/pg_config"
> -          wrapProgram "$dev/bin/pg_config" --argv0 "$out/bin/pg_config"
> +          rm "$out/bin/pg_config"
> +          make -C src/common pg_config.env
> +          install -D src/common/pg_config.env "$dev/nix-support/pg_config.env"

Added a test in #392418.
