From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Sun, 10 Nov 2024 16:30:40 +0000
Message-ID: <350353.rc1835734828@nixpkgs.nixlore.dev>
In-Reply-To: <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.patch.0d9b64a98ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1835734828
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  makeFlags = [ "USE_PGXS=1" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/share/postgresql/extension
> +    mv *.so $out/lib
> +    mv *.sql *.control $out/share/postgresql/extension
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib $out/share/postgresql/extension
    mv *.so $out/lib
    mv *.sql *.control $out/share/postgresql/extension
    runHook postInstall
  '';
```
I think you need to use *.dylib or something on Darwin.
