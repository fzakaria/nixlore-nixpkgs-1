From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unify pkg.override and drv.overrideAttrs
Date: Wed, 10 Aug 2022 16:59:02 +0000
Message-ID: <295039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**

Noting that
 - each overriding method adds overhead, both in UX and in complexity in the code that implements the fixpoints (e.g. hacks such as adding back `.override` after `.overrideAttrs`)
 - each overriding method is separated from the next overriding method by a function, such as the package definition functions
 - a function definition + application can be similar to a set of options
 - usually the function is only called once, thereby resembling module composition more than functional programming

we can reduce the package definition to a single fixpoint and single overriding mechanism.

**Goal**

This issue is done when `.override` has become unnecessary.


**Example**

A package definition currently looks as follows.

```nix
{ pkg1, pkg2, stdenv }:

stdenv.mkDerivation (self: {
  buildInputs = [ pkg1 pkg2 ];
})
```

Instead it could look like


```nix
pkgs:

pkgs.stdenv.mkDerivation (self: {
  # deps here is a "local" variable, not passed to builtins.mkDerivation
  deps = {
    inherit (pkgs) pkg1 pkg2;
  };
  buildInputs = [ self.deps.pkg1 self.deps.pkg2 ];
})
```

which can be reduced with function reflection "syntax sugar" to:

```nix
pkgs:

pkgs.stdenv.mkDerivation ({ pkg1, pkg2 }: self: {
  buildInputs = [ pkg1 pkg2 ];
})
```

and have its boilerplate DRY-ed into a function that is used similarly to `callPackage` today to become

```nix
{ pkg1, pkg2 }: self: {
  buildInputs = [ pkg1 pkg2 ];
}
```

**Alternatives**

Another way to approach this is to merge `callPackage` and `mkPackage` into one function, and possibly reduce `mkDerivation` to a function we generally don't override.

**Notes**

Note that this also resolves the problem of dependency choices having to be specified in `all-packages.nix`. Refs NixOS/nixpkgs#295042 

`mkDerivation` does not support local variables yet. This touches on the idea of a `mkPackage` function that leaves the actual derivation stuff up to its caller. Refs NixOS/nixpkgs#295044

Open question: how does cross compilation splicing fit into this picture?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295039
