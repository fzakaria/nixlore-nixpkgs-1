From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Fri, 19 Jul 2024 05:45:35 +0000
Message-ID: <323549.r2187358798@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#pullrequestreview-2187358798
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would much rather see `lib` have a
```nix
filterMap =
  pred: f: list:
  filter pred (map f list);
```
than a version that uses `null`, with my main reason being that it mirrors a potential
```nix
filterMapAttrs =
  pred: f: attrs:
  listToAttrs (
    concatMap (
      name:
      let
        value = f name attrs.${name};
      in
      if pred name value then [ { inherit name value; } ] else [ ]
    ) (attrNames attrs)
  );
```
that can return an attrset that's still lazy in its values. You mention that that `filterAttrs` is strict in the items, but `lib.filterAttrs` is strict in attr names and *not* strict in attr values. Forcing values is less avoidable in a list, but I'm writing some code that filters attrsets based solely on their names (which are required to be eager anyways) right now. I especially think that there's value in a `builtins.filterMapAttrs` with the above signature (note how even though attr names don't change, `listToAttrs` still has to be used in a library implementation) and I wouldn't want `lib.filterMap` to be that different.

Your `filterMap` semantics would be `filterMap (value: value != null)` under my proposed signature.

I'd also like to see some bench results for your current `filterMap` implementation using `foldl'` compared to an implementation using `filter` & `map` and an implementation using `concatMap`.
