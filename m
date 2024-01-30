From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Tue, 30 Jan 2024 16:34:54 +0000
Message-ID: <280821.rc1471569135@nixpkgs.nixlore.dev>
In-Reply-To: <280821.rc1470310436@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.rc1470310436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1471569135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,414 @@
> [...]
> +  extras = cfg.package.optional-dependencies.redis
> +    ++ lib.optionals (cfg.settings.database.backend == "mysql") cfg.package.optional-dependencies.mysql
> +    ++ lib.optionals (cfg.settings.database.backend == "postgresql") cfg.package.optional-dependencies.postgres;
> +
> +  pythonEnv = cfg.package.python.buildEnv.override {
> +    extraLibs = [ (cfg.package.python.pkgs.toPythonModule cfg.package) ]
> +      ++ (with cfg.package.python.pkgs; [ gunicorn ]
> +      ++ lib.optional cfg.celery.enable celery) ++ extras;

It should only rebuild the env and not trigger rebuilds of dependency packages.
