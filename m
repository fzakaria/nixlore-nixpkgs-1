From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 05 Aug 2024 08:41:22 +0000
Message-ID: <325541.rc1703751320@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695154979@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695154979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1703751320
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

I thought about it a bit, but I think I'd like to leave it like it is. Personally I sometimes take comfort in knowing a semi-static location for the service configuration (compare to having to peel the path out of the systemd service definition every time the config changes) and I don't like the idea of wrapping all weblate binaries so much, even though I understand that it'd totally work to wrap the binary twice.
