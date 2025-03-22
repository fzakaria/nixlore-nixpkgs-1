From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sat, 22 Mar 2025 17:49:37 +0000
Message-ID: <388807.rc2008827063@nixpkgs.nixlore.dev>
In-Reply-To: <388807.rc2008805812@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev> <388807.rc2008805812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#discussion_r2008827063
X-GitHub-Login: Ma27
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

> We can ofc only test this for native builds

Should've been more explicit here, but you're right :) 

> I'll think about it and come up with something.

Cool, thanks!
