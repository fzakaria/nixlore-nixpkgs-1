From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 14:17:23 +0000
Message-ID: <413097.rc2133857366@nixpkgs.nixlore.dev>
In-Reply-To: <413097.patch.a51a17618dbb@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev> <413097.patch.a51a17618dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#discussion_r2133857366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/get-nixos-module-maintainers.nix b/ci/eval/compare/get-nixos-module-maintainers.nix
> @@ -0,0 +1,55 @@
> [...]
> +  This script is a best-effort evaluation and makes no guarantee of being able to extract the maintainers from all files.
> +
> +  Usage:
> +
> +    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE>
> +  or
> +    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE> | jq '.maintainers + [.teams[].members[]] | .[] | .github' -r
> +*/

I'm not sure what the intent of a standalone script to get the maintainers is. We want to integrate this into CI, right?

If so, this should be part of `ci/eval/compare/maintainers.nix`, not something separate. This file already takes `changedpathsjson` as input, which is the list of touched files. It currently returns a list of packages by maintainers. Maybe it can return something like `{ packages: [...]; modules: [...]; }` for each maintainer instead?
