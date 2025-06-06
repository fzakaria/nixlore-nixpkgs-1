From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 07:53:14 +0000
Message-ID: <413765.rc2131702234@nixpkgs.nixlore.dev>
In-Reply-To: <413765.patch.58cbbb741369@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev> <413765.patch.58cbbb741369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#discussion_r2131702234
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio-plugins/package.nix b/pkgs/by-name/sq/sqlitestudio-plugins/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Official plugins for SQLiteStudio, a free, open source, multi-platform SQLite database manager";
> +    homepage = "https://sqlitestudio.pl/";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
> +    maintainers = with lib.maintainers; [ asterismono ];
> +  };

You can

```suggestion
  meta = sqlitestudio.meta // {
    description = "Official plugins for SQLiteStudio, a free, open source, multi-platform SQLite database manager";
    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
  };
```


While the license should be `gpl3Only` as the author doesn't state "or any later versions" but explicitly mentioned the version elsewhere. This can be changed in `sqlitestudio`.
