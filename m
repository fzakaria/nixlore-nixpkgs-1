From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Mon, 10 Mar 2025 19:44:06 +0000
Message-ID: <371091.rc1987917721@nixpkgs.nixlore.dev>
In-Reply-To: <371091.rc1986417763@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.rc1986417763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r1987917721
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

This was needed just to build the package, even if someone would only use it with hiqlite. I copied and modified this from another package that faced a similar issue, probably could've been done with hiqlite too. Upstream very quickly resolved it and comitted the sqlx files that are needed for building, so we don't need to start up a db and run the migrations anymore. Further info: https://github.com/sebadob/rauthy/issues/678
