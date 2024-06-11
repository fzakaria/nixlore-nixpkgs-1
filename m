From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:29:36 +0000
Message-ID: <319048.rc1634783010@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634783010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
> @@ -1,79 +1,38 @@
> [...]
>        services.memcached.enable = true;
>      };
>    };
>  
> -  testScript = let
> +  test-helpers.init = let
>      configureMemcached = pkgs.writeScript "configure-memcached" ''
>        #!${pkgs.runtimeShell}

```suggestion
    configureMemcached = pkgs.writeShellScript "configure-memcached" ''
```
