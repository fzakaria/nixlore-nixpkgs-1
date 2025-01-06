From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Mon, 06 Jan 2025 08:41:10 +0000
Message-ID: <361174.rc1903845577@nixpkgs.nixlore.dev>
In-Reply-To: <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev> <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#discussion_r1903845577
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -8,7 +8,16 @@ let
> [...]
> +  package = cfg.package.override ({
> +    withImagemagick = cfg.imagemagick;
> +  }
> +    // lib.optionalAttrs (lib.elem "mysql" cfg.extraDatabaseProviders) { withMysql = true; }
> +    // lib.optionalAttrs (lib.elem "postgresql" cfg.extraDatabaseProviders) { withPgsql = true; }
> +    // lib.optionalAttrs (lib.elem "redis" cfg.extraDatabaseProviders) { withRedis = true; }
> +    // lib.optionalAttrs (lib.elem "sqlite" cfg.extraDatabaseProviders) { withSqlite = true; }
> +  );

As a simpler alternative, how about we don't touch the package at all and expand the documentation of `services.ejabberd.package` to include those overrides. It can be something looks like this:
```
services.ejabberd.package
    The ejabberd package to use.

    Type: package

    Default: pkgs.ejabberd

    Example:
        pkgs.ejabberd.override {
          withImagemagick = true;
          withMysql = true;
          withPgsql = true;
          withRedis = true;
          withSqlite = true;
        }

    Declared by:
        <nixpkgs/nixos/modules/services/networking/ejabberd.nix>
```
For the old `services.ejabberd.imagemagick` option, we can deprecate that and ask users to override `services.ejabberd.package`.

I find it cleaner because sometimes users may expect that the running one is exactly the one they passed to the `services.ejabberd.package` option
