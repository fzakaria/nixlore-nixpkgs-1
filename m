From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Tue, 27 Feb 2024 13:27:20 +0000
Message-ID: <278454.rc1504234155@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1442718838@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1442718838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1504234155
X-GitHub-Login: anoadragon453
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

A `credentialsFile` option was added in [`4ebf2b5` (#278454)](https://github.com/NixOS/nixpkgs/pull/278454/commits/4ebf2b54b09589e35eccb1a565bfb124cb7d09ba#diff-2e9f7142b77cb4eedc4f5be6abaeb7b40f92fdfe8f23ea9b262338f3e402f86aR39).
