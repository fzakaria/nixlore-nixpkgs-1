From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Sun, 21 Sep 2025 10:22:42 +0000
Message-ID: <273815.c3315901019@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3315901019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One reading would be that this does introduce structured DI hints [...] "aliases".

These are good intuitions. It does a bit more than aliasing, but that's ok.
I think of the expressions like `pkgs.boost_180` in the example as *defaults*.

> you choose the "absolute (attribute) paths" approach

Absolute in a universe where `pkgs` is the origin, but many such universes exist and can be passed into this package function. For a Nixpkgs package, the expectation is of course that it's *a* `pkgs` from the monorepo, of which many exist.

> rather than asking for a scope-relative "boost_180"

It is possible to request `boost_180` as a `deps` dependency and then use it as the default for `boost`.
```nix
{
  deps = { pkgs, boost_180, ... }: {
    inherit (pkgs) boost_180;
    boost = boost_180;
  };
# ...
```

> how would you approach subscopes such as `python3XXPackages`


I'm not sure that a flat scope is desirable.
If the scope is more of an overlay of sorts, it could be modeled as such.
Otherwise, it seems better to model it as an explicit input:

```nix
{
  deps = { pkgs, pythonPkgs, ... }: {
    boost = pkgs.boost_180;
    pythonPkgs = pkgs.python3Packages;
    inherit (pythonPkgs) numpy pandas;
  };
#...
```

Then a scope can be implemented as
- A separate attrset that may (or may not!) be part of `pkgs`
- A mechanism to automatically set (override) a specific dependency attribute (such as `pythonPkgs` here)

In Nixpkgs we'd only need to provide a default for `pythonPkgs` in packages that aren't defined as part of the python package set.

> Would you present them with different global fixpoints?..

Kind of? Their default is somewhat global if it's provided, and realistically those package sets are part of the "global" package set, the `pkgs` fixpoint.

Whether they are their own fixpoints seems like a separate discussion. Since they're part of the `pkgs` fixpoint, they could rely on that fixpoint to find themselves. Might solve some overlay vs package set interactions perhaps, idk.
I try not to redesign everything at once, so that it's more feasible to migrate, but yes, dependency injection and package set structure do interact.
