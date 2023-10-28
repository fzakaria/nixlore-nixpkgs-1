From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.anything: fix merge for stringCoercibleSet
Date: Sat, 28 Oct 2023 13:55:07 +0000
Message-ID: <262570.c1783819005@nixpkgs.nixlore.dev>
In-Reply-To: <262570@nixpkgs.nixlore.dev>
References: <262570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262570#issuecomment-1783819005
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely up-to-date, but could you check how this relates to #223064?

The `types.packages` type touched by the mentioned PR is not the same as the `stringCoercibleSet` used in `types.anything`.

So sum it up:

#### types.packages
Accepts either:
  - any /nix/store/xxx paths  (which is why the PR doesn't work as is)
  - attribute sets with {type = "derivation"}
  
#### stringCoercibleSet
Accepts either:
  - attrsets that have an `outPath` attribute
  - attrsets that have a `__toString` attributes

#### I don't think an `outPath` based check is what we want, because:
- For both `stringCoercibleSet` in `types.anything` as well as `types.package`, the existance of `outPath` is not guaranteed.
- It breaks compatibility with multi derivation packages which has outputs produced by different derivations.
- It ignores all the parts of the derivation attrset that don't affect the outPath(s). Examples:
  - I might want to distribute a package under a different license, but the module system would accidentally overwrite its instance with another license
  - I might have added a smarter `overrideAttrs` function for that package, but the merge would revert that change by picking another instance.
  
---

Considering the above, I think the cleanest way of checking for package equality is checking that the attribute sets are equal and prevent nix from comparing via `outPath`:
```
nix-repl> hello == (hello // {foo = 1;})  # not a good check as it ignores possibly relevant attrs
true

nix-repl> betterCheck = p1: p2: removeAttrs p1 ["outPath"] == removeAttrs p2 ["outPath"]

nix-repl> betterCheck hello (hello // {foo = 1;})
false
```

EDIT:
I noticed that removing the outPath from the equation completely isn't a good idea either, as it is possible to have two equl attrsets that only differ in their `outPaths`. But this can be fixed:
```
betterCheck = p1: p2: removeAttrs p1 ["outPath"] == removeAttrs p2 ["outPath"] && p1.outPath or null == p2.outPath or null
```
