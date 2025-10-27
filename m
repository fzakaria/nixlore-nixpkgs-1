From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 10:27:24 +0000
Message-ID: <422272.c3450558514@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3450558514
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think these two cases are equivalent:

-  `functionThatDoesntExist`
```nix
description = functionThatDoesntExist "...";
```

This is objectively broken code - a bug in users code.
The fact that this PR exposes users to their bug is due to laziness.

- Recursive submodule

```nix
childModule = types.submodule {
  options.child = mkOption {
    type = types.either types.str childModule;
  };
};
```

valid, correct code

- Type-checks all values correctly
- Has a clear semantic meaning (recursive tree structure)
- Works perfectly at runtime
- Is (presumably) used in real-world configs

The only "problem" is that `getSubOptions` can't traverse it. But that's a limitation of the documentation system, not a bug in the type.

Proposed solutions:

For case 2, we have several options as we pointed out earlier:

1. Add cycle/depth tracking to `getSubOptions`
2. Add `types.typePlug` for users to mark recursion points
3. The ideal solution would involve a migration of getSubOptions to something that can render recursive types properly. This is a generic solution for a generic problem: recursive types exist.

We shouldn't call correct types "broken" just because the documentation system doesn't handle them yet.

If we merge this PR right now it is a breaking change, which was promised to be avoided if possible. 
Users of these types have documentation with limitations; after this PR, users of these types would not have documentation at all.

---

~~@roberth @infinisil  @MattSturgeon: What if we try merging; and revert if anyone raises an issue?
It would be annoying for them though to figure out why their docs are broken and questionable if they find this PR~~

EDIT: I think this is probably a bad idea. It should be explored how a  non-breaking way is feasible
