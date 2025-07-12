From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 14:17:04 +0000
Message-ID: <424558.c3065564104@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065564104
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already did give an example, but I'll flesh it out in more detail:
> 
> I have a flake-parts-based flake, and I want to add an app to it:
> 
> ```
> apps.myapp = {
>   type = "app";
>   program = pkgs.writeScript "myapp" "someprogram arg1 arg2 | anotherprogram";
> };
> ```
> 
> Flake-parts is using `lib.getExe` when the value given is not a string (since nix won't accept a non-string `program` anyway), as an attempt to, well, "get the executable." But this doesn't work. I'm _forced_ to use `pkgs.writeScriptBin` (or wrap it in `"${...}"` just to force it to a string), even though I'm well aware this will definitely never be treated like a package.
> 
> You could argue this is a flake-parts issue, but they simply don't have the information necessary to fix it even if they tried.

This doesn’t work without `flake-parts` either, though:

```
yuyuko:/v/f/y/m/T/tmp.SGbt4mLJbm
❭ cat flake.nix
{
  outputs =
    { nixpkgs, ... }:
    {
      apps = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (system: {
        default = {
          type = "app";
          program = nixpkgs.legacyPackages.${system}.writeScript "test" ''
            printf 'test\n'
          '';
        };
      });
    };
}

yuyuko:/v/f/y/m/T/tmp.SGbt4mLJbm
❭ nix run .
error: 'apps.x86_64-darwin.default.program' is not a string but a set
```

You have to do the `${…}` thing there too. So `program` really does need to be a string and not a package.

IMO this handling is just a bad interface on the `flake-parts` end. It could introduce a `package` option instead, and `program` could default to `lib.getExe config.package`, which would eliminate this ambiguity (`lib.getExe` would throw a warning, and we should certainly make it an error sooner or later now that most everything in Nixpkgs has `meta.mainProgram` set).

But, I don’t think this is “an example of when it’s more convenient to use the raw store path builders *and* you really want it to be able to be processed genetically by other code”, because after all there is no disadvantage at all to using the `*Bin` form here (beyond the general confusion that this wonky conversion on the `flakes-part` end causes).

Honestly, though, I’m not sure what the point of apps is meant to be. You can’t put them in `environment.systemPackages` and they don’t work with `nix profile install` either; they feel distinctly second class. I don’t think they have any advantage over the `packages` output, and they certainly have disadvantages, so… I would suggest just using `packages`. (But this is, I realize, orthogonal.)

> I guess my thought process here comes down to the idea that `lib.getExe` is a kind of coercion function, from a "package" to an "executable", and in dynamically typed languages, I expect coercion functions to be safe to use even when they weren't actually necessary. In python, for example, if you call `int()` on something that's already an int, no harm is done, allowing it to be used for normalization-like purposes when working with data of unknown type.

In that case, we would expect it to also be idempotent:

```
nix-repl> lib.getExe (lib.getExe hello)
error:
       … caused by explicit throw
         at /nix/store/jd4winwrh5h05z0awh233z9daglgyfx1-source/lib/asserts.nix:50:34:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                                  ^
           51|

       error: lib.meta.getExe': The first argument is of type string, but it should be a derivation instead.
```

But I don’t think changing that would be a good idea, either. I don’t consider `lib.getExe` a coercion – just a function with pretty well‐defined semantics, from packages of a certain structure to a path within that package. We’ve been moving in the direction of more explicit, more structured APIs, going from `${pkg}/bin/${pkg.pname}` to `lib.getExe pkg` based on `pname` to `lib.getExe pkg` based on `meta.mainProgram`, and a derivation outputting an unstructured store path is fundamentally a *half‐completed* kind of thing, not something that should be exposed as an end‐user consumable. Apps make this weird, for sure, but that’s just a combination of apps themselves being half‐ (or even quarter‐) baked and `flake-parts` making a questionable choice of interface around them.
