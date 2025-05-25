From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename `specialArgs`
Date: Sun, 25 May 2025 14:03:34 +0000
Message-ID: <410812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Problem

`specialArgs` was [introduced](https://github.com/NixOS/nixpkgs/commit/b13cb5461433ccf7ae1a2e8d2691c3111441e984) into the module system as a possibly temporary fix, not as a proper feature. (Nowadays we manage it as a project in its own right, times have changed!)

It has since grown to be an indispensable feature, despite it's uninspired name.

It is now a source of doubt and uncertainty.

## What it does

> An attribute set of module arguments that can be used in imports.
>
> This is in contrast to config._module.args, which is only available after all imports have been resolved.

&mdash; [the manual](https://nixos.org/manual/nixpkgs/stable/#module-system-lib-evalModules-param-specialArgs)

## Why it can't be simplified away

Module evaluation is an elaborate `lib.fix (merge modules)`. It is fundamentally not possible to have the result of `merge modules` *change* `modules` without fixpoint iteration, which is a no-go for numerous reasons.

## Why we use it in practice

We have mechanical reasons, such as references and logic in `imports`, but also "engineering" reasons why it's useful.

## Cost of a better name

- `_module.args` is more flexible. Using `specialArgs` precludes merging and documentation (does that work? not sure, but it should)
  - Switching between the two leads to really bad errors unless provider and consumer are updated simultaneously. (Infinite recursions or silently ignored definitions, depending on direction of the switch) This makes the wrong choice costly.
- `specialArgs` is fairly widely used. It won't be anything complicated, and I suppose users will be happy to have a better name for this thing.

## Deprecation

This is manageable.

I'd recommend a forward compatible deprecation cycle:
- Add alternative silently, wait for it to be widely available (one release cycle)
- Add warning, wait one release cycle
- Add custom error, wait a few release cycles
- If `specialArgs` wasn't immortalized too far on the web, remove all traces

## What do we call it?

Brainstorming...

Using `specialArgs` is equivalent to using the lexical scope (with anonymous modules), but we only get one lexical scope (unlike `importApply` which is secretly an anonymous module on the inside).

`specialArgs` do not support merging or overriding.
They provide a context that is unaffected by the modules.

Ideas
- `importArgs`: too specific. It is somewhat more widely applicable.
- `bootstrapArgs`: might be confused for a domain-specific thing
- `fixedArgs`: non-overridable, non-mergeable. Not to be confused with `lib.fix`. (Also I've considered to pass the module arguments to `specialArgs`, which would make this a double-entente. That's fun, but also confusing as readers think they're done learning after inferring a meaning.
- `hardcodedArgs`
- `moduleContext`
- `sealedContext`
- `ambientModuleArgs`
- `staticModuleContext`

Choices
- **`context` vs `args`**
  - `context` highlights usage pattern and is sufficiently vague that it covers the use cases
  - `args` highlights the effect of becoming module arguments
  - `args` doesn't translate well to callers who may adopt this term (e.g. `nixosSystem`)
  - `moduleArgs` doubles down on this but becomes verbose as it needs a qualifier (it's not _all_ module args!)
  - `context` somewhat captures the immutable nature
- **`const` / `fixed` / `static`**

Reject
- `preMerge`, `noOverride`: too specific
- `anchor`, `root`: too vague
- `scope`: too closed to _scoped_, which this is decidedly not


(will revisit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410812
