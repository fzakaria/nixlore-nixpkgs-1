From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Thu, 05 Sep 2024 12:05:06 +0000
Message-ID: <338267.rc1745338900@nixpkgs.nixlore.dev>
In-Reply-To: <338267.rc1744672101@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.rc1744672101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r1745338900
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -372,7 +444,56 @@ let
> [...]
> -  checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
> +  checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta)
> +
> +    # Extended checks for problems, as they do not fit the module system
> +    ++ lib.optionals (meta ? problems) (
> +
> +      # Check problem kinds are correct
> +      lib.pipe meta.problems [

- Don't keep calling mapAttrsToList
  mapAttrsToList is `attrs: map fn (attrNames attrs)`.
  You should store attrNames in a variable and keep reusing that

- lib.remove null -> concatMap
  Nix has an optimisation for empty lists

The code below is a good simple example:
``` nix

# Check that problem has a message (required field)
++ lib.pipe meta.problems [
  (lib.mapAttrsToList (    name: problem:
    if problem ? message then
      null
    else
      "key 'meta.problems.${name}.message' is missing"
    ))
    (lib.remove null)
]
```
->
``` nix
let
  # Stick this in the outermost scope where it makes sense
  problemNames = attrNames meta.problems;
in
  # Nix has an optimisation for returning empty lists
  # And another optimisation for lists with <= 2 elements
  concatMap (name: if meta.problems.${name} ? message then [] else [ "key 'meta.problems.${name}.message' is missing" ])
```
