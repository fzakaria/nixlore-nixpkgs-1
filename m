From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init defaultComposedFunctor for types.{attrsWith,listOf}
Date: Wed, 18 Dec 2024 15:10:32 +0000
Message-ID: <366015.r2512117414@nixpkgs.nixlore.dev>
In-Reply-To: <366015@nixpkgs.nixlore.dev>
References: <366015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366015#pullrequestreview-2512117414
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Discussed this together in a meeting with @hsjobeki:
- This should only be an internal refactoring, no new function should be exposed
- The function can be specific to an `elemType` payload, e.g. `elemTypeFunctor`, which can then also implement the merge for `elemType` specifically
- The deprecation message makes sense to have for types that currently use `wrapped`

In the future we could also imagine an interface like this for creating types with appropriate functors more easily:

```nix
submoduleWith = createAttrType {
  # Doesn't need to stay in sync with `submoduleWith` anymore
  # because the name is decoupled from the `lib.types` identifier
  name = "submodule";
  payloadSpec = {
    modules = {
      # No default, required argument
      binOp = a: b: a ++ b;
    };
    specialArgs = {
      default = {};
      binOp = unionOfDisjoint;
    }
    # ...
  };
  # Gets a functor/typeMerge based on the above spec
  create = { modules, specialArgs }: mkOptionType {
    description = "...";
    merge = "...";
    # ...
  };
};
```
