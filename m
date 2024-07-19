From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Fri, 19 Jul 2024 14:18:08 +0000
Message-ID: <323549.c2239287032@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#issuecomment-2239287032
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb010g Your function behaves like `pred: f: attrs: mapAttrs f (filterAttrs pred) attrs`, i.e. map after filter. Shouldn't it be `mapFilterAttrs` then?
Also I'm not sure we should have it because it doesn't pass the [Fairbairn threshold](https://wiki.haskell.org/Fairbairn_threshold).
`filterMap` is also close to that threshold, but at least does a bit more than just sequencing two functions, specifically because everything happens in a single callback. That's useful because you can have a `let` binding in the callback for both the purpose of filtering as well as transforming. (Solving similar problem to the module system types' distinct `check` and `merge` functions.)


> You mention that that `filterAttrs` is strict in the items

I agree it is a little too hand-wavy what I [wrote](https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1674056956).

Regarding the implementation of a function like `filterMapAttrs`, `concatMapAttrs` might be a good choice to build on. Or become a good choice, because I'd consider adding that functions to the `builtins`. It seems to be most general form of attrset transforming functions after `zipAttrsWith`, which adds list allocations that `concatMapAttrs` wouldn't need.
As for strictness, `concatMapAttrs` works fine, because you can return the relevant part of the attrset while the "map" part of the computation is only performed when the attribute value is evaluated. Also if you use `concatMapAttrs` directly instead of via `filterMapAttrs`, you get to write `let` bindings that are used by both the "predicate" logic and the "map" logic, similar to what this PR achieves.
