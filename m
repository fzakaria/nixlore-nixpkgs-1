From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ejabberd: configDir, other tweaks
Date: Mon, 06 Jan 2025 11:21:23 +0000
Message-ID: <361174.rc1904034194@nixpkgs.nixlore.dev>
In-Reply-To: <361174.rc1903845577@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev> <361174.rc1903845577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174#discussion_r1904034194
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

Those parameters existed before I contributed to the package, and I am kind of neutral about them. We can add some comments in the example if they do sound confusing

(GitHub doesn't allow me to add comments on unchanged lines, sorry about that)
```nix
options.services.ejabberd.package = lib.mkPackageOption pkgs "ejabberd" {
  example = ''
    pkgs.ejabberd.override {
      withImagemagick = true; # ImageMagick
      withMysql = true; # MySQL
      withPgsql = true; # PostgreSQL
      withRedis = true; # Redis
      withSqlite = true; # SQLite
    }
  '';
};
```
