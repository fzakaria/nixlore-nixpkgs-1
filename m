From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 21 Dec 2024 12:19:46 +0000
Message-ID: <366046.rc1894615047@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1894615047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -0,0 +1,123 @@
> [...]
> +          # ".meta.position" has the following form:
> +          #   "pkgs/tools/package-management/nix/default.nix:155"
> +          # We transform it to the following:
> +          #   { file = "pkgs/tools/package-management/nix/default.nix"; }
> +          { file = lib.head (lib.splitString ":" (drv.meta.position or "")); }
> +        ]
> +      )
> +    ));

I know this is an extension on top of the current ofborg behavior, but maybe a good time to discuss it:

Can we extend the "relevant file names" for a derivation to include some dependent files like patches or setup hooks?

I remember having to look up maintainers from the derivation manually when changing the `setup-hook.sh`.

I think some basic rules could be:
- if the path ends in `/default.nix` or the path ends in `/package.nix` and is in `/by-name/`, then
- add all files in the same directory (recursively) to the list of relevant files.

A random example that would benefit from it:

`pkgs/by-name/me/meson/package.nix` would include changes to all the patch and `.sh` files in the same folder.
