From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 12 Jul 2024 16:24:14 +0000
Message-ID: <294504.rc1676169855@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1676167040@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1676167040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1676169855
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -157,43 +172,45 @@ let
> [...]
> -        substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv'.cc}/bin/ld ld
> +        moveToOutput "bin/ecpg" "$dev"
> +        moveToOutput "lib/pgxs" "$dev"
> +
> +        # Pretend pg_config is located in $out/bin to return correct paths, but
> +        # actually have it in -dev to avoid pulling in all other outputs.
> +        moveToOutput "bin/pg_config" "$dev"
> +        touch "$out/bin/pg_config" && chmod +x "$out/bin/pg_config"

This has not been asked before, I think. IIRC, pg_config itself looks for the path of... pg_config to use as some kind of default prefix or so... - and then does some path magic based on that.

I will confirm again what the reason was exactly and add a comment.
