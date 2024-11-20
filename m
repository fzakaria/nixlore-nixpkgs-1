From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Wed, 20 Nov 2024 23:38:34 +0000
Message-ID: <357681.c2489758786@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2489758786
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a Haskeller, this function confused me briefly, as its `either :: (a -> r) -> (b -> r) -> Either a b -> r` function is also typically called with two arguments, but does something very different.
While Haskell isn't Nix, Nix does have an attrset shape close to Rust's `Err` type, which is isomorphic to `Either`, which sees similar use. This would be the shape of the return value of `tryEval`.

A problem with the name "either" is that in natural language use, it does not convey a bias towards the one or the other. (And also the Haskell type suffers from this, coincidentally)

These two reasons lead me to believe that a better name could be found for this function.
I'd be ok with `coalesce` from SQL (only objection being that variable arity could be thought of as a list, which I would not advocate for, but marks a difference).
Other ideas would be
- `fallback` (suffering from the same lack of "bias")
- `otherwise`, requiring that you imagine the function name between the arguments, which is not too uncommon I think
  - `orElse`
- `orNullable` (hinting at the "nullable" family of functions; this would be the 3rd member)

Definitiely a :+1: for adding a function that performs this pretty fundamental operation
