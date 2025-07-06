From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: add dev output
Date: Sun, 06 Jul 2025 16:41:57 +0000
Message-ID: <422969.rc2188459799@nixpkgs.nixlore.dev>
In-Reply-To: <422969.patch.7451df7a5ee5@nixpkgs.nixlore.dev>
References: <422969@nixpkgs.nixlore.dev> <422969.patch.7451df7a5ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422969#discussion_r2188459799
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -641,76 +641,84 @@ let
> [...]
> +                  makeBinaryWrapper
> +                  postgresql
> +                  ;
> +              } (ps: installedExtensions ++ f' ps);
> +          };
> +        }).overrideAttrs
> +          {
> +            # buildEnv doesn't support passing `outputs`, so going via overrideAttrs.

Not a big fan of this, but OK.
