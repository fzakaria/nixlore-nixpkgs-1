From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 12 Jul 2024 16:21:27 +0000
Message-ID: <294504.rc1676167040@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1676167040
X-GitHub-Login: Ma27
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

I hope this hasn't been asked before, but why again do we touch another pg_config in $out?
