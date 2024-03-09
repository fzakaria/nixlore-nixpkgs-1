From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 17:52:20 +0000
Message-ID: <294194.rc1518633737@nixpkgs.nixlore.dev>
In-Reply-To: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518633737
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,127 @@ rec {
> [...]
> +
> +    `makeScope` returns an attribute set of a form called `scope`, which also contains the final attributes produced by `f`:
> +
> +    ```
> +    scope :: {
> +      callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
> +      newScope = AttrSet -> scope
> +      overrideScope = (AttrSet -> AttrSet) -> scope

This type is incorrect, it can also take a self: super: ... overlay, I'm guessing someone detects if it's a function at some stage. As far as I can tell it also does accept the form specified here but I've not sat down at the computer and checked. 

example: https://github.com/NixOS/nixpkgs/blob/8b8bc2c64b2bafa9d1984b89fa4a2268cecf52e5/pkgs/development/compilers/ghcjs/8.10/common-overrides.nix#L15
