From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lib.types: improve and generalize interface for how to create types.
Date: Fri, 30 May 2025 22:04:59 +0000
Message-ID: <412493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412493
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why we should improve interface for creating a type: 

- Having simple interfaces to create a type.
- Downstream should work exactly the same as in nixpkgs
- Allow better overriding of type internals such as parts of the 'payload'
- Allow overriding of `check` or `merge`
- type.functor always refers to lib.types, which is non-native for downstream users.
- Attributes like getSubModules, substSubModules must be drilled through all composed types, but are only used by `submodule` ultimately.
- Users need to understand a lot of complexity like type-merging, value merging, descriptionClass, getSubOptions, etc.


Some idea from a drafting session with @infinisil:

```nix
submoduleWith = createType {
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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412493
