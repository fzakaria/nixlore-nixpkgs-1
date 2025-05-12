From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Mon, 12 May 2025 09:18:06 +0000
Message-ID: <391544.r2832247017@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#pullrequestreview-2832247017
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a very significant PR, and it needs some issues to be addressed before we can unleash this onto the ecosystem.

### Small clarification on `checkAndMerge`

Something like `checkAndMerge` is required for the (efficient) propagation of "metadata" through the type interface.
Concretely, this is because the computation work of e.g. `submodule` happens through the `merge` function, which can only return the `removeAttrs config ["_module"]` value, as part of the `submodule` contract. (otherwise we'd be spelling out things like `config.fileSystems."/".config.device` all the time, which would be unpleasant, let's say)

In order to achieve the intended functionality - accessing things like `options` anywhere in the configuration - we have no choice but to create an alternative to `merge`.

### Changing the _type_ interface

The type interface (`_type = "optionType";`) is an implicit interface that's made somewhat explicit by `mkOptionType`, but this function has very limited control over the types it produces in practice, because it is fairly common practice to refine existing types into new types using the `//` operator.

This creates a lack of control that makes it impossible to handle such cases in an architecturally pleasant way, and somewhat difficult to handle altogether.

In order not to break such usages, the burden of handling both the new and old methods (`merge` vs `checkAndMerge`) falls on the caller, as we have relatively few direct callers of the type interface, and even fewer where the distinction between these methods is all that relevant.
We should make sure that everything users want to do with `//` can be done with helper functions instead, and when that's done, we can start warning about the `//` usages we can detect.

When @hsjobeki and I worked on this during OceanSprint, we originally tried to have a nice and consistent type interface, which always has a `checkAndMerge` function, but this would obstruct our ability to detect usages such as `// { check = ... };` and handle them accordingly.
(See also the review comment on `mkOptionType`)

### `check` functionality

This part of the solution is still underdeveloped, and needs some more exploration before I'd feel comfortable approving these changes. (It's a bit of a research-y PR)

`check` serves multiple purposes.
- It is applied to each definition to make sure mistakes are reported nicely in the context of the module where the mistake was made, as opposed to just an option path
- It is used by `types.either` and `types.coercedTo` to decide which type to delegate to.

It being a separate function is somewhat problematic
- People make wrong assumptions about it
- It can not share computation with the merge functionality

Furthermore, since the `check` interface (definition value -> bool) is very limited, the error reporting is actually not great. No custom error message are possible.

This PR currently does not do much to alleviate these problems, and it may muddy the water for future such improvements. I believe this should be part of the PR's scope, unfortunately, because delaying it vastly increases the cost of doing it, as well as posing a risk of committing to a mistake that causes yet more complexity to handle all the "versions" of the type interface correctly (noting that users write their own types too, and multiple versions of `lib` occasionally interact).

I believe the replacement of `check` should be an attribute in the `checkAndMerge` result. This allows the definition checking logic and merging logic to share a closure, which may have a positive effect on performance for the same reason as why `value` and `valueMeta` or combined into that attrset.
It might also positively affect [taggedSubmodule](https://github.com/NixOS/nixpkgs/pull/254790). (unsure)
Due to `checkAndMerge` receiving a list of definitions, this `check`, this attribute needs to check a _list_ of definitions. This should usually be done with a helper function.
Instead of returning `false`, this attribute could return an error string, and `null` for the current `check x == true` case. (better than `true` because a string isn't a valid `if` condition anyway, so let's not make a wrong impression. Also `nullOr str` is a good model for it, nicer than `either str (enum [false])`)

### Naming

We settled on `checkAndMerge` for the time being, but it's somewhat misleading.
It does capture a high-level essence of the purpose of the function, but I believe we'd be better off with a more low-level name that only describes what _it_ does, and not what _its attributes_ do. This then helps create the correct mental model for what it is and how it behaves.
I'm thinking something like:
```nix
# old checkAndMerge
withDefinitions = loc: defs: {
  # old check, but an error string instead.
  # add "head" to signal that it's not a deep check, or at least usually isn't
  # this also leaves space for a possible deep `error` attribute, a bit like `tryEval (deepSeq value)` but without `tryEval` and able to return an error message as a string. (out of scope for this PR)
  headError = <...>;

  value = <...>;
  
  valueMeta = <...>;
}
```
