From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Sun, 10 Nov 2024 16:30:11 +0000
Message-ID: <350353.rc1835734728@nixpkgs.nixlore.dev>
In-Reply-To: <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1835734728
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mv *.sql *.control $out/share/postgresql/extension
> +  '';
> +
> +  meta = with lib; {
> +    description = "SQLite Foreign Data Wrapper for PostgreSQL";
> +    homepage = "https://github.com/pgspider/sqlite_fdw";
> +    maintainers = with maintainers; [ apfelkuchen6 ];
> +    platforms = platforms.unix;

Please set platforms = linux or fix the Darwin build failure
```
       > Running phase: installPhase
       > mv: missing destination file operand after '/nix/store/kxzxm94b3di0acd7g1prcbfqp69s3112-sqlite_fdw-2.4.0/lib'
       > Try 'mv --help' for more information.
```
