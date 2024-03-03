From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 03 Mar 2024 11:41:11 +0000
Message-ID: <292993.rc1510246033@nixpkgs.nixlore.dev>
In-Reply-To: <292993.patch.14b3ea2789ef@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.patch.14b3ea2789ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1510246033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -14,7 +14,7 @@ let
>        #     package = pkgs.postgresql_<major>;
>        #   };
>        # works.
> -      base = if cfg.enableJIT && !cfg.package.jitSupport then cfg.package.withJIT else cfg.package;
> +      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package.withoutJIT;

This could be considered a bugfix instead of a refactor, too. The idea here seems to be that `enableIT = true|false` should be the source of truth regarding JIT. This works when passing `postgresql` as the package, and doing `enableJIT = true;`.

But doing the inverse, i.e. passing `postgresql_jit` and then doing `enableJIT = false;` would not have disabled JIT before. Now it does.

Should I split that piece in a separate commit?
