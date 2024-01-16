From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Tue, 16 Jan 2024 12:24:01 +0000
Message-ID: <278454.rc1453355563@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1453355563
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  postInstall = let
> +    start_script = writeShellScript "start-mealie" ''
> +      export STATIC_FILES="${frontend}"
> +      ${python3Packages.gunicorn}/bin/gunicorn "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
> +    '';
> +  in ''
> +    mkdir -p $out/config $out/bin
> +    ${lib.getExe gnused} 's+script_location = alembic+script_location = ${src}/alembic+g' ${src}/alembic.ini > $out/config/alembic.ini

Use [`substitute`](https://nixos.org/manual/nixpkgs/unstable/#fun-substitute)/[`substituteInPlace`](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteInPlace) instead of `sed`:

```suggestion
    substitute ${src}/alembic.ini $out/config/alembic.ini \
      --replace 'script_location = alembic' 'script_location = ${src}/alembic'
```
