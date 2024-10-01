From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Tue, 01 Oct 2024 07:22:13 +0000
Message-ID: <344216.rc1782243488@nixpkgs.nixlore.dev>
In-Reply-To: <344216.rc1781965008@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.rc1781965008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1782243488
X-GitHub-Login: hsjobeki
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

@infinisil I am unsure how to solve the option name merging. Are we sure this is a valid module definition?

I think to fix this we need to change how  `modules.mergeOptionDecls` works?
```nix
# Option definition 1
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
# Option definition 2 (same option, same type, different <name> placeholder)
({ lib, ... }: {
          options.mergedName = lib.mkOption {
            type = lib.types.attrsOf (lib.types.submodule {});
          };
})
```
And we might also need to make sure merging nested paths and conflicting placeholders

e.g.  `[<bar> <name> <name>]`  `[<name> <foo> <baz>]`  `[<foo> <name> <name>]` -> `[<?> <foo> <baz>]`

So basically we need to decide which of the two functions we will take, when merging two options declarations?

`getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<${name}>"]);` (`name = "id"`)
`getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<${name}>"]);` (`name = "name"`)

I couldnt find a way yet. But if you have a solution  i'd be very thankfull.
