From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: properly escape arguments to psql in init-db script
Date: Mon, 18 Dec 2023 10:16:17 +0000
Message-ID: <274556.rc1429860126@nixpkgs.nixlore.dev>
In-Reply-To: <274556.patch.4dd61b6e68ad@nixpkgs.nixlore.dev>
References: <274556@nixpkgs.nixlore.dev> <274556.patch.4dd61b6e68ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274556#discussion_r1429860126
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -711,31 +711,28 @@ in {
> [...]
> -        cat > $PGPASSFILE <<EOF
> -        ${cfg.database.host}:${toString cfg.database.port}:${cfg.database.name}:${cfg.database.user}:$(cat ${cfg.database.passwordFile})
> -        EOF
> -
> +        export PGPASSWORD="$(cat '${cfg.database.passwordFile}')"
>        '' + ''
> -        if [ `psql ${cfg.database.name} -c \
> +        if [ `psql ${lib.escapeShellArg cfg.database.name} -c \

Just one last nit, since you are touching that line: The database name is already set through `PGDATABASE`, so we can just remove it here.
```suggestion
        if [ `psql -c \
```
