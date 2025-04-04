From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.types.addCheck is broken
Date: Fri, 04 Apr 2025 12:37:09 +0000
Message-ID: <396021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396021
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title suggests *weird* bugs may happen if people use `types.addCheck` to extend types with a custom check.
Using `addCheck` correctly is **not** generically possible currently and requires a refactoring of how type-merging works.

```nix
  stringWithCheck = types.addCheck types.str (v: throw "Always fails. No value allowed.");

  eval = evalModules {
    modules = [
      # two modules using both the same type, even both with the check
      {
        options.foo = mkOption {
          type = stringWithCheck;
          default = "foo";
        };
      }
      {
        options.foo = mkOption {
          type = stringWithCheck;
        };
      }
    ];
  };
```

During type merging the check is discarded and a new type `str` is produced. The check is not passed through.

This can lead to surprising behavior, because it is non-trivial to predict when type-merging is performed.
Also type-merging is module system internal behavior that the user shouldn't be required to understand

> [!TIP]
> Some advice i can give:
>
> If you are reading this because you wanted to mutate `check` in a safe way.
> There are two workarounds:
>
> - Make sure type-merging is not performed (I.e. when you have the control over that, make sure to define only one option for one option-path, ~~or use addCheck only on types that don't support type merging~~ ( -> isn't really possible all types in `lib.types` support type merging it seems )
>
> - If you don't have the control over who creates options, using your type. Consider creating your own type
> 
> If a `addCheck` added check is discarded you won't be notified. 
> Make sure your check actually runs before using `addCheck` (i.e. via adding lib.traceVal or throw )
>
> #### Turning off type-merging
>
> There are multiple ways of disabling type merging. However thats only possible for custom types. All types in `lib.types` support > type merging. (except: `types.coercedTo` )
>
>```
>     myRaw = mkOptionType {
>       name = "raw";
>       description = "raw value";
>       descriptionClass = "noun";
>       check = value: true;
>       merge = mergeOneOption; # this is the value merge function, NOT the type-merge
>       typeMerge = f: null; # disables type merging, because it returns null all the time
>       # Works alternatively, but more complex and kind of internal
>       functor = {
>          payload = {}; # some non-null value;
>          binOp = a: b: null; # always return null;
>       };
>    };
>```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396021
