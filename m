From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Sun, 12 May 2024 01:42:51 +0000
Message-ID: <309064.rc1597533517@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1597533517
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

> I was also thinking, since you promote the `pkgs/by-name` usage, how about putting these details inside the expression, inside the `let` `in`? Then you could leave `all-packages.nix` completely.

The current documentation about `by-name` puts some effort in preserving the `.override` interface:

  - https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
  - https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines

That being said, we have two possibilities:

1. Expect an unpatched `shaderc` as input, patch and compile it inside the expression, and after that build duckstation itself
2. Expect an already patched `shaderc` as input and use it as is.

The second approach looks more natural, since it does not subject the user to a bad surprise.

If by any reason the user of `duckstation` expression wants to override `shaderc`, theey is free to do so.
In the first case, the user would be forced to undo the expression, probably using `overrideAttrs`.

In a certain sense it is an application of [POLA](https://docs.freebsd.org/en/books/handbook/glossary/#pola-glossary).
