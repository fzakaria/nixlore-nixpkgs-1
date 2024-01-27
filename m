From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Sat, 27 Jan 2024 09:06:21 +0000
Message-ID: <270696.rc1468424336@nixpkgs.nixlore.dev>
In-Reply-To: <270696.rc1408495764@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.rc1408495764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1468424336
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -149,7 +149,17 @@ rec {
> [...]
>    */
> -  callPackageWith = autoArgs: fn: args:
> +  callPackageWith =
> +    # Extra arguments that should be passed to all packages.
> +    # This is usually set to `pkgs` itself so that package names can be used as
> +    # function arguments.
> +    autoArgs:
> +    # A function that produces a package, or a path to a file containing such a function.

Unfortunately, `makeOverridable` below is only intended to operate on packages, and specifically the flavor produced by `mkDerivation` and its callers.

If you think that's not cool, consider to
- https://github.com/NixOS/nixpkgs/issues/273815
