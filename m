From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 02:37:55 +0000
Message-ID: <269356.rc1407001687@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1407001687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
> @@ -0,0 +1,77 @@
> [...]
> +#!/usr/bin/env nix-shell
> +# When using as a callable script, passing `--argstr path some/path` overrides $PWD.
> +#!nix-shell -p nix -i "nix-env -qaP --no-name --out-path --arg checkMeta true --argstr path $PWD -f"
> +{ checkMeta
> +, path ? ./../..
> +
> +# used by pkgs/top-level/release-attrnames-superset.nix
> +, attrNamesOnly ? false

I guess this and the `lib/tests/release.nix` change is only meant to be here until ofborg switches to `release-attrpaths-superset.nix`? Because otherwise this file would be better inlined
