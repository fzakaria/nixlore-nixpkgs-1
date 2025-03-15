From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sat, 15 Mar 2025 12:21:48 +0000
Message-ID: <388807.rc1996809423@nixpkgs.nixlore.dev>
In-Reply-To: <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev> <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#discussion_r1996809423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -466,6 +461,8 @@ let
>              postgresql = this;
>            };
>  
> +          pg_config = buildPackages.callPackage ./pg_config.nix { inherit (finalAttrs) finalPackage; };

TODO: Expose the `pg_config` passthru on the withPackages wrapper as well.
