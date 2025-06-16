From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Mon, 16 Jun 2025 08:56:11 +0000
Message-ID: <413162.c2975664003@nixpkgs.nixlore.dev>
In-Reply-To: <413162@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#issuecomment-2975664003
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil i am running into a contradiction with the design where we need to make a decision, or maybe we come up with a solution:

```nix
[
      {
        options.set = mkOption {
          type = types.setWith {
            elemType = types.submodule (
              { config, ... }:
              {
                options.key = mkOption {
                  type = types.str;
                  default = config.foo + config.bar;
                };
                options.foo = mkOption { };
                options.bar = mkOption { };
              }
            );
            toKey = m: m.key;
          };
        };
      }
      {
        set = [
          {
            key = "A";
            foo = "foo";
          }
        ];
      }
      {
        set = [
          {
            key = "A";
            bar = "bar";
          }
        ];
      }
]
```

Do we expect the submodules to be grouped by key, then merged.
Or are we merging single list values,
in which case these two entries would be independent and fail (because they are missing `foo` / `bar` respectively)

In case we first group by the key, we are passing a `raw`definition value to `toKey` in case we first merge we pass the finalValue
But in this case we cannot evaluate the final value without first grouping by key. (See the conraction) But maybe there is a solution....


i.e. passing `merge [ singleDef ]` to to key.

It seems when i try to get the key from the merged value by key that is an infinite recursion....

Here is what i did (working state):

```nix
definitionsByKey = zipAttrsWith (n: vs: vs)
(lib.concatMap (
( def:
  map (
  # This is not a merged value!
    rawValue:
      let
        key = toKey rawValue;
      in
       { ${key} = { value = rawValue; inherit (def) file; }; }
   ) def.value
) defs)
mergedByKey = (key: defs: (mergeDefinitions loc elemType defs).mergedValue) definitionsByKey;
```

To summarize it: 
Key is used for grouping definitions and then call merge -> value
Value cannot be used for calling `toKey` because that is a loop
