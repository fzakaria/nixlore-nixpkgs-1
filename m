From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 01 Feb 2024 20:47:37 +0000
Message-ID: <278454.rc1475129088@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475129088
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    mkdir -p $out/config $out/bin
> +    substitute ${src}/alembic.ini $out/config/alembic.ini \
> +      --replace 'script_location = alembic' 'script_location = ${src}/alembic'
> +
> +    rm -f $out/bin/*
> +    ln -s $out/${python.sitePackages}/mealie/db/init_db.py $out/bin/init_db.py
> +    cp ${start_script} $out/bin/start-mealie
> +    chmod +x $out/bin/start-mealie

```suggestion
    install -Dm555 ${start_script} $out/bin/start-mealie
```
