From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 12:49:23 +0000
Message-ID: <325541.rc1695154979@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695154979
X-GitHub-Login: Radvendii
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

What % of deployments are likely to have to change settings frequently at runtime? If it's like 90%, this is probably fine. If it's like 10%, I would have a `cfg.mutableSettings` that controls whether this happens. If it's somewhere in between, well it's a judgment call.

It adds complexity because if the settings get changed at runtime and then changed in the NixOS configuration and redeployed, what takes precedence?
