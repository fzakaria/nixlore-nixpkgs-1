From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Sat, 06 Sep 2025 10:30:17 +0000
Message-ID: <371091.rc2326841159@nixpkgs.nixlore.dev>
In-Reply-To: <371091.rc1986417763@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.rc1986417763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r2326841159
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    pg_ctl start -D postgres-work -o "-k $PGDATA -h \"\""
> +    createuser -h $PGDATA rauthy -R -S
> +    createdb -h $PGDATA --owner=rauthy rauthy
> +
> +    # populate postgres database that will be access when building
> +    cargo sqlx database setup --source migrations/postgres
> +    cargo sqlx prepare --workspace
> +  '';

I removed this recently the latest Rauthy version is no longer using `sqlx`
