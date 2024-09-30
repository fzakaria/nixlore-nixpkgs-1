From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Mon, 30 Sep 2024 23:59:40 +0000
Message-ID: <344216.rc1781965008@nixpkgs.nixlore.dev>
In-Reply-To: <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1781965008
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -568,48 +568,52 @@ rec {
> [...]
>        emptyValue = { value = {}; };
> -      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
> +      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<${name}>"]);
>        getSubModules = elemType.getSubModules;
> -      substSubModules = m: lazyAttrsOf (elemType.substSubModules m);
> -      functor = (defaultFunctor name) // { wrapped = elemType; };
> +      substSubModules = m: attrsWith { elemType = elemType.substSubModules m; inherit name lazy; };
> +      functor = (defaultFunctor typeName) // { wrapped = elemType; };

Type merging is not well behaved right now. Here's the start of a test suite for that:
```nix
(import ./lib).evalModules {
  modules = [

    {
      imports = [
        ({ lib, ... }: {
          options.mergedLazy = lib.mkOption {
            type = lib.types.attrsWith {
              lazy = true;
              elemType = lib.types.int;
            };
          };
        })

        ({ lib, ... }: {
          options.mergedLazy = lib.mkOption {
            type = lib.types.attrsWith {
              lazy = true;
              elemType = lib.types.int;
            };
          };
        })

        ({ config, ... }: {
          # Can only evaluate if lazy
          mergedLazy.bar = config.mergedLazy.baz + 1;
          mergedLazy.baz = 10;
        })
      ];
    }

    {
      imports = [
        ({ lib, ... }: {
          options.mergedName = lib.mkOption {
            type = lib.types.attrsWith {
              name = "id";
              elemType = lib.types.submodule {
                options.nested = lib.mkOption {};
              };
            };
          };
        })
        ({ lib, ... }: {
          options.mergedName = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule {});
          };
        })
        ({ lib, options, ... }: {
          options.nameWhenMerged = lib.mkOption {
            default = (options.mergedName.type.getSubOptions options.mergedName.loc).nested.loc;
          };
        })
      ];
    }
  ];
}
```
Merging of `lazy = true` doesn't work:
```
$ nix-instantiate --eval test.nix -A config.mergedLazy --strict
error: infinite recursion encountered
```
`lazy` should only be merged successfully if the values of both types are the same.

Merging of `name` doesn't work:
```
$ nix-instantiate --eval test.nix -A config.nameWhenMerged --strict
[ "mergedName" "<name>" "nested" ]
```
This should return `<id>` instead. `name` should be merged by prioritising non-default values.
