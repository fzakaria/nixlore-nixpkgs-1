From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 12:07:04 +0000
Message-ID: <278454.rc1475979257@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1475852035@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1475852035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475979257
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    '';
> +  in ''
> +    mkdir -p $out/config $out/bin
> +    substitute ${src}/alembic.ini $out/config/alembic.ini \
> +      --replace 'script_location = alembic' 'script_location = ${src}/alembic'
> +
> +    rm -f $out/bin/*
> +    ln -s $out/${python.sitePackages}/mealie/db/init_db.py $out/bin/init_db.py

Fair enough, I just didn't find a way to wrap it properly (as it's dependent on some Python imports relative to script path).
Sorry I'll need an example of how to do this
