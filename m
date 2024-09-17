From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-studio: init at 0.1.27
Date: Tue, 17 Sep 2024 23:45:09 +0000
Message-ID: <341807.rc1764218968@nixpkgs.nixlore.dev>
In-Reply-To: <341807.patch.229c15a739a7@nixpkgs.nixlore.dev>
References: <341807@nixpkgs.nixlore.dev> <341807.patch.229c15a739a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341807#discussion_r1764218968
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "SQL Database Explorer [SQLite, libSQL, PostgreSQL, MySQL/MariaDB, DuckDB, ClickHouse]";
> +    homepage = "https://github.com/frectonz/sql-studio";
> +    mainProgram = "sql-studio";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.frectonz ];
> +    platforms = lib.platforms.linux;

I think this would be a better way to note that the program should support darwin *in theory*. (also requires `stdenv` in arguments)

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    broken = stdenv.isDarwin;
```
