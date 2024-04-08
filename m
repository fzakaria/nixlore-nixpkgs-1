From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Mon, 08 Apr 2024 16:18:31 +0000
Message-ID: <301350.c2043165149@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2043165149
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivating transformation

From `pkgs/applications/audio/curseradio/default.nix`:

```
  patches = [
    (substituteAll {
      src = ./mpv.patch;
      inherit mpv;
    })
  ];
```

Into something like this, after `nixfmt` has its way:

```
  patches = [
    (substituteInPatch ./mpv.patch { inherit mpv; })
  ];
```

According to a quick grep, there's around 340 of these throughout the codebase, making up the majority of the roughly 430 uses of `substituteAll`.

Simple cases:
- `rg -A1 --no-heading --no-filename --no-line-number -tnix -F '(substituteAll {' | rg -F 'src = ./' | wc -l`

All cases:
- `rg --no-heading --no-filename --no-line-number -tnix -F 'substituteAll {' | wc -l`

# Goals

1. **Textually shorter than `substituteAll`** for the majority case, where the thing being replaced lives in the repository rather that acquired through a fetcher or part of a more complicated substitution pipeline.
4. **Uses `--subst-var-by` exclusively.** I definitely understand the generality point you're making, Robert, w.r.t. `replace` and using attrsets with `"@thing@"` as the keys. However, I think the ergonomics of normal-looking names in the `.nix` files makes me want to continue the `name` to `@name@` substitution throughout the codebase.
5. **Has a `checkPhase`**: when there are remaining `@...@` tokens in the output, will fail. This would be wrong for the general-purpose `substitute` function but net positive for the patch substitution use case. This is the main reason for wanting `--subst-var-by` exclusively.
6. **Has a name that reflects its main use case.** The name I initially chose, `substituteAttrs`, didn't hit this mark. Perhaps `substituteInPatch` might.
7. **Clean separation of derivation attrs and replacement attrs.** The attrsets for the derivation itself and the attrset for the substitutions cannot be confused. This is the sin that `substituteAll` commits.

## Details

### On the attempted overloading with attrsets

> We often use attrsets to represent files, such as package attrsets or cleanSourceWith return values, so this behavior could be confusing.

This point makes me believe I've taken a wrong turn in this PR as first drafted, especially with as general-purpose a name as `substituteAttrs`. There's definitely still room for something easier to use than a raw list of command line parameters to substitute, but I think the two-argument variant with a `isAttrs` check dies on this point.

The goal here is to concoct something like `callPackage`, which I find _extremely_ easy to use and understand. In its shortest form, it's `callPackage ./path.nix { }`; in its longest, it's `callPackage (...complicated expression ... ) (... huge set of replacements ...)`.... but neither form causes the other grief, as I see it.

### On the order of parameters

I agree that if the function is named `substituteAttrs`, the parameter order should be `replacements: thing-being-substituted`. I'm inspired by `callPackage` and its argument order, which I find really intuitive. What do you think about the name `substituteInPatch` or `substituteInFile`, both of which invite a file as the next parameter?

I don't find the currying argument or the re-use argument very persuasive, because I don't see very many complicated substitutions throughout the codebase. Instead, each one is fairly bespoke to the file being substituted in, and the derivation that needs that substitution. If there are multiple files that need the same substitutions, having them fall back on the general-purpose `substitute` function seems like a wise choice.
