From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Sun, 29 Sep 2024 20:30:08 +0000
Message-ID: <344039.rc1780165455@nixpkgs.nixlore.dev>
In-Reply-To: <344039.r2335992750@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.r2335992750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1780165455
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +      if [[ -d "$out${postgresql.man}" ]]; then
> +          mkdir -p "''${man:-$out}"
> +          cp -alt "''${man:-$out}" "$out${postgresql.man}"/*
> +          rm -r "$out${postgresql.man}"
> +      fi
> +
> +      # In some cases (postgis) parts of the install script
> +      # actually work "ok", before we add DESTDIR, so some

```suggestion
      # actually work "OK", before we add DESTDIR, so some
```
or
```suggestion
      # actually work "okey", before we add DESTDIR, so some
```
