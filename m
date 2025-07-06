From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: add dev output
Date: Sun, 06 Jul 2025 18:07:00 +0000
Message-ID: <422969.rc2188504462@nixpkgs.nixlore.dev>
In-Reply-To: <422969.rc2188459799@nixpkgs.nixlore.dev>
References: <422969@nixpkgs.nixlore.dev> <422969.rc2188459799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422969#discussion_r2188504462
X-GitHub-Login: wolfgangwalther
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

I'd probably defer answering this question till after `buildEnv` has `structuredAttrs` support. That's because I wanted to add `outputChecks` as well to prevent regressions, but those only work with structuredAttrs. And enabling them.. broke the whole buildEnv. So I intend to, eventually, first fix structuredAttrs, then look output+checks support at once.
