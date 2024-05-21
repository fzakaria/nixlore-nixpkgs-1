From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Tue, 21 May 2024 15:36:15 +0000
Message-ID: <313408.rc1608543016@nixpkgs.nixlore.dev>
In-Reply-To: <313408.patch.40a49ab68f51@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.patch.40a49ab68f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1608543016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table/collect-data/default.nix b/doc/doc-support/python-interpreter-table/collect-data/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  #  Combine results from interpreters and aliases zipped by ${interpreterFieldValue}.
> +  tableData = zipAttrsWith (_: values: values) [aliases interpreters];
> +
> +  /* Return a list of table rows as attrsets.
> +    The table columns are ${pkgKey}, ${aliases} and ${interpreterFieldValue}.
> +  */
> +  toRows = data: let
> +      toComparable = import ./nix/toComparable.nix { inherit (pkgs) lib; };

We should really pass in pkgs and lib

```suggestion
{ pkgs }:
let
  inherit (lib) attrNames mapAttrsToList mergeAttrsList zipAttrsWith sortOn;

  interpreters = import ./interpreters.nix { inherit lib; inherit (pkgs) pythonInterpreters; };
  aliases = let
      # Collect interpreter keys to be excluded from the aliases set
      excludeList = mapAttrsToList (_: value: value.pkgKey) interpreters;
    in import ./aliases.nix { inherit lib pkgs excludeList; };

  #  Combine results from interpreters and aliases zipped by ${interpreterFieldValue}.
  tableData = zipAttrsWith (_: values: values) [aliases interpreters];

  /* Return a list of table rows as attrsets.
    The table columns are ${pkgKey}, ${aliases} and ${interpreterFieldValue}.
  */
  toRows = data: let
      toComparable = import ./nix/toComparable.nix { inherit lib; };
```
