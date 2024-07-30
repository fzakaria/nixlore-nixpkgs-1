From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:44:33 +0000
Message-ID: <325541.rc1697638641@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695154979@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695154979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697638641
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +    # We only support the PostgreSQL backend in this module
> +    dependencies = old.dependencies ++ cfg.package.optional-dependencies.postgres;
> +    # Use a settings module in dataDir, to avoid having to rebuild the package
> +    # when user changes settings.
> +    makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
> +      "--set PYTHONPATH  \"${settingsDir}\""
> +      "--set DJANGO_SETTINGS_MODULE \"settings\""
> +    ];

1. I realised that `staticRoot`/`compressRoot` were remnants of before I figured out to use a `settingsDir`. I removed these!
2. Yes, when one creates the first admin user for example, using the `weblate` executable in path. In the flake, I used weblate-env for this, which is now unnecessary. Also the migration service calls weblate directly.
