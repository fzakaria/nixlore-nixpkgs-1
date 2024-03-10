From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 17:17:47 +0000
Message-ID: <292993.rc1518902164@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1510246033@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1510246033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518902164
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

I added a commit in #293996 - we can discuss there whether we want to keep it or not.
