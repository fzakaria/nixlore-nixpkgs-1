From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Fri, 01 Nov 2024 15:10:09 +0000
Message-ID: <352679.rc1825934863@nixpkgs.nixlore.dev>
In-Reply-To: <352679.rc1825853642@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev> <352679.rc1825853642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#discussion_r1825934863
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -38,7 +38,7 @@ let
>        #     package = pkgs.postgresql_<major>;
>        #   };
>        # works.
> -      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package.withoutJIT;
> +      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package;

I guess this fact (source of truth of jitiness) could be stated in the docs for the `enableJit` configuration option, so maybe extend on that?
