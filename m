From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Wed, 29 Oct 2025 09:29:31 +0000
Message-ID: <422272.c3460564377@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3460564377
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> childModule = types.submodule {
>   options.child = mkOption {
>     type = types.either types.str childModule;
>   };
> };
> ```
> 
> valid, correct code
> 
> * Type-checks all values correctly
> * Has a clear semantic meaning (recursive tree structure)
> * Works perfectly at runtime
> * Is (presumably) used in real-world configs
> 
> The only "problem" is that `getSubOptions` can't traverse it. But that's a limitation of the documentation system, not a bug in the type.

But it _can_ traverse it. `getSubOptions` here will return something that looks like `{ options.child = { … }; }`. It's just that the code that calls this will walk the returned options and call `getSubOptions` again. This isn't a limitation of the documentation system, it's a consequence of the fact that the user defined a module that has an infinite sea of options. Asking to document this module means asking to document the option `child`, and the option `child.child`, and the option `child.child.child`, and the option `child.child.child.child`, etc.

If you don't try to build documentation, then this type will work perfectly fine as well. There's no infinite recursion when poking at the type. It's only infinite recursion when trying to build documentation, as it gathers the options and finds an infinite amount of them.

> 1. Add cycle/depth tracking to `getSubOptions`

This doesn't fix anything, because `getSubOptions` isn't recursing infinitely!

The infinite recursion problem with `getSubOptions` is if we define `either` to recurse unconditionally, instead of only recursing into `either` and `submodule`, and you call this on a recursive type that _doesn't contain submodules_. It's a very different problem than what you've been talking about. The infinite recursion in `getSubOptions` is when calling it on a type that doesn't have options, and we risk recursing infinitely to discovery that. I do think it would be good to have a solution that would allow for actually finding the options in `either str (attrsOf someSubmodule)` without causing infinite recursion on `formats.json`, but that's not a reason to block this PR. And, importantly, doing this doesn't do anything to solve the problem of trying to document an infinite amount of options.

If your worry is an infinitely recursive submodule that generates an infinite amount of options without using `visible = "shallow"` then some sort of recursion limit could be added to `optionAttrSetToDocList` instead. But I still think it's true that anyone that writes a recursive submodule without `visible = "shallow"` has broken code and shouldn't be surprised when generating the manual recurses infinitely in `optionAttrSetToDocList`.

> We shouldn't call correct types "broken" just because the documentation system doesn't handle them yet.

A recursive submodule that doesn't set `visible = "shallow"` _isn't correct_. It's not that the documentation system doesn't handle them yet, it's that asking to document an infinite amount of options is obviously going to recurse infinitely.

---

I think I have a better example for the equivalence in broken code here. A recursive submodule without `visible = "shallow"` is like writing

```nix
options.someOpt = mkOption {
  type = types.either types.str (types.submodule {
    options.child = mkOption {
      type = types.str;
    };
  });
}
```

This type is missing the `description` of the nested option. With nixpkgs today this is fine because the option will get omitted from docs, but with this PR this will end up producing an error when building the docs, even though the option is perfectly usable. And similarly, a recursive submodule that uses `either` in its definition will work fine today because it will get skipped in docs, but with this PR the documentation build will start failing with infinite recursion while collecting options even though the submodule is perfectly usable otherwise. In both cases the user forgot to specify something (the `description` in this example, or `visible = "shallow"` for the recursive submodule) and that will cause documentation generation to fail.

If we say "we cannot risk breaking any users" then that means we simply cannot fix `either` to allow for documenting options that get skipped today, because there is nothing we can possibly do that will protect us from users that have documentation issues with options that are currently being skipped. If we instead say we don't want to break any users that have written options that are perfectly correct, then this PR is fine because it doesn't break those users. Recursive types are perfectly fine with this PR, that's the whole reason it limits its recursion to only `either` and `submodule`, `getSubOptions` will not recurse infinitely. The only problem is when a user has created an infinitely recursive set of options without doing anything to prevent that infinite set of options from being documented (e.g. `visible = "shallow"`), and those users shouldn't be surprised when it breaks.
