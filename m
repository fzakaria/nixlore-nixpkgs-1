From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] irrd: 4.3.0.post1 -> 4.4.2
Date: Tue, 12 Dec 2023 12:24:28 +0000
Message-ID: <271179.rc1423917615@nixpkgs.nixlore.dev>
In-Reply-To: <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
References: <271179@nixpkgs.nixlore.dev> <271179.patch.456fb81283c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271179#discussion_r1423917615
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -134,10 +139,16 @@ py.pkgs.buildPythonPackage rec {
> [...]
>  
> +    export SMTPD_HOST=127.0.0.1
>      export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
>      export IRRD_REDIS_URL="redis://localhost/1"
>    '';
>  
> +  postgresqlTestSetupPost = ''
> +    echo "track_commit_timestamp=on" >> $PGDATA/postgresql.conf

Why do we need this for our tests? Documentation only states to use this for query-only replicas? Similar to `hot_standby_feedback`?
