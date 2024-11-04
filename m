From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `shell.nix`: Support `nix-shell -A`
Date: Mon, 04 Nov 2024 12:55:19 +0000
Message-ID: <353240.rc1827688630@nixpkgs.nixlore.dev>
In-Reply-To: <353240.rc1827037472@nixpkgs.nixlore.dev>
References: <353240@nixpkgs.nixlore.dev> <353240.rc1827037472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353240#discussion_r1827688630
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -17,8 +17,17 @@
> [...]
> +    # this file is intended to produce a shell in the first place,
> +    # and a `_type` tag could confuse some code.
> +    "_type"
> +  ];
>  in
> -pkgs.mkShellNoCC {
> +curPkgs
> +// pkgs.mkShellNoCC {

They're similar, except for two differences:
- the effect of `pkg // foo` is not preserved in the return value of `pkg.overrideAttrs` or any other such functions that re-evaluate the package function
- `//` is simple and not subject to change

For these reasons I would
- use `passthru` in cases where the new attributes relate strongly to the package (in this case the shell) and if the new attrs should be preserved in the return value of `overrideAttrs`
- use `//` in cases where the addition is circumstantial. Another example would be testing a static build of a package in the `tests` attribute. Using `passthru` for that would create an expectation that overrides are applied to that test, but they're not, so it'd be better for such a `tests` test to be omitted after `overrideAttrs`.

In this case, calling `overrideAttrs` only needs to produce a shell, and not the whole package set, so we don't need `passthru`.
I also think `//` is nicer because it makes it clear which attrset wins when there's a conflict; the shell, and we don't need to check how `mkDerivation` works or test it to confirm.
