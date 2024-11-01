From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Fri, 01 Nov 2024 14:01:03 +0000
Message-ID: <352679.rc1825853642@nixpkgs.nixlore.dev>
In-Reply-To: <352679.patch.7228f60dc956@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev> <352679.patch.7228f60dc956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#discussion_r1825853642
X-GitHub-Login: Ma27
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

This effectively reverts the following valid bugfix: 1682b4cc393dffbadedf8b869a3942965b056743
