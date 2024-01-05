From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:32:40 +0000
Message-ID: <278454.rc1442718838@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442718838
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +        ExecStartPre = pkgs.writeShellScript "startup-mealie.sh" ''
> +          ${lib.getExe pkgs.gnused} 's+script_location = alembic+script_location = ${pkg.src}/alembic+g' ${pkg.src}/alembic.ini > $ALEMBIC_CONFIG_FPATH
> +          ${pkg.interpreter} ${pkg}/lib/${pkg.python.libPrefix}/site-packages/mealie/db/init_db.py
> +        '';
> +        ExecStart = "${pkg.pythonPkg.gunicorn}/bin/gunicorn -b ${cfg.host}:${builtins.toString cfg.port} -k uvicorn.workers.UvicornWorker mealie.app:app";
> +        StateDirectory = "mealie";
> +        LogsDirectory = "mealie";
> +      };

One thing which is missing is a `credentialsFile` option, I will refer you to [my pyload PR](https://github.com/NixOS/nixpkgs/pull/276547) as an example, but there should be plenty more in various modules.
