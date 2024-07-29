From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 17:32:19 +0000
Message-ID: <325541.rc1695611969@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695154979@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695154979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695611969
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

I think the wording is not great here. The settings aren't mutable actually, they are just symlinked into `/var/lib`, so that we don't have a `/nix/store` reference to the settings in the weblate closure. Changing the module configuration will always deploy and restart the right settings. There wouldn't be any state.

I'll refine the comment.
