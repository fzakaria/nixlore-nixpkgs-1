From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 19:08:08 +0000
Message-ID: <292993.rc1518182826@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1510246033@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1510246033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518182826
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

Could this change be the reason why the PR was tagged `rebuild-linux: 1-10`? I didn't expect any rebuilds at all.

In the latest push, I changed that to return `else cfg.package` as before, to not actually change anything here.

@Ma27 do you agree with the change in principal? If so, I would add it as a separate commit to the next PR, which does contain rebuilds.
