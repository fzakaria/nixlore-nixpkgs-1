From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 20 Jan 2024 21:59:12 +0000
Message-ID: <278454.rc1460674758@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1460674758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    '';
> +  in ''
> +    mkdir -p $out/config $out/bin
> +    substitute ${src}/alembic.ini $out/config/alembic.ini \
> +      --replace 'script_location = alembic' 'script_location = ${src}/alembic'
> +
> +    rm -f $out/bin/*
> +    ln -s $out/lib/${python3.libPrefix}/site-packages/mealie/db/init_db.py $out/bin/init_db.py

```suggestion
    ln -s $out/${python3.sitePackages}/mealie/db/init_db.py $out/bin/init_db.py
```
