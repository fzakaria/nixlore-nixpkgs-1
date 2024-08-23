From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 23 Aug 2024 16:46:23 +0000
Message-ID: <294504.rc1729248420@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1729248420
X-GitHub-Login: Ma27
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

Does the executable need to be empty? Otherwise it may output something like `to actually use pg_config, use the dev output` (w/o referencing it of course).
