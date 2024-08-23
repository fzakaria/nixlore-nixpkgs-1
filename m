From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 23 Aug 2024 19:38:35 +0000
Message-ID: <294504.rc1729437035@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1729248420@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1729248420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1729437035
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -141,70 +183,61 @@ let
> [...]
> +        moveToOutput "lib/pgxs" "$dev"
> +
> +        # Pretend pg_config is located in $out/bin to return correct paths, but
> +        # actually have it in -dev to avoid pulling in all other outputs.
> +        moveToOutput "bin/pg_config" "$dev"
> +        # To prevent a "pg_config: could not find own program executable" error, we fake
> +        # pg_config in the default output.
> +        touch "$out/bin/pg_config" && chmod +x "$out/bin/pg_config"

Done!
