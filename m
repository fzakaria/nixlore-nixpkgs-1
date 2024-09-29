From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Sun, 29 Sep 2024 20:28:55 +0000
Message-ID: <344039.rc1780165291@nixpkgs.nixlore.dev>
In-Reply-To: <344039.r2335992750@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.r2335992750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1780165291
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +#
> +# 5. Just set DESTDIR to the extensions's output and then clean up afterward. This will
> +#    result in paths like this:
> +#      /nix/store/<extension-output>/nix/store/<postgresql-output>/...
> +#    Directly after the installPhase, we'll move the files in the right folder.
> +#    This seems to work consistently across all extensions we have in nixpkgs right now.
> +#    Of course, it would break down for any extension that doesn't support DESTDIR -
> +#    but that just means PGXS is not used either, so that's ok.

```suggestion
#    but that just means PGXS is not used either, so that's OK.
```
or
```suggestion
#    but that just means PGXS is not used either, so that's okey.
```
