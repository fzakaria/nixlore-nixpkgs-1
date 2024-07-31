From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Wed, 31 Jul 2024 17:23:14 +0000
Message-ID: <325541.rc1698859357@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695154979@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695154979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1698859357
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

How do you feel about adding another layer of wrapper instead? Something like
```
wrappedWeblate = pkgs.runCommand "wrap-weblate" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
  mkdir -p $out/bin
  makeWrapper ${cfg.package}/bin/weblate $out/bin/weblate \
    --set PYTHONPATH "${settings_py}"
    --set DJANGO_SETTINGS_MODULE "settings"
'';
```
It trades complexity in one place for complexity somewhere else, so I'll leave the judgment call to you. Personally `tmpfiles.d` and symlinking store paths as runtime paths feels like icky state and therefore a last resort. It's not actually so bad in this case, though.
