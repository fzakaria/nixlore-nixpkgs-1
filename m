From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: make option types overridable
Date: Mon, 01 Apr 2024 15:37:31 +0000
Message-ID: <300672.c2029997265@nixpkgs.nixlore.dev>
In-Reply-To: <300672@nixpkgs.nixlore.dev>
References: <300672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300672#issuecomment-2029997265
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thoughts:
- Constructing an option in one go, without overriding, is a bit more efficient than overriding, because you don't have to construct the wrong thing first.
  - Not much of a problem for parameterless types that would be constructed anyway, such as `types.str`.
- A `.override` attr on options adds a small cost to *all* types, but is probably significant at NixOS scale, considering that `submodule` etc construct many types.
  - `lib.overrideOptionType t` does not suffer from this, unlike `t.override`.
- I feel ambivalent towards the flattening of lists, but maybe I can convince myself.
  - It makes the type not compose with itself, which is not great, but `listOf (listOf x)` is already an antipattern for data modeling reasons. Surely the inner list should be named, and therefore be `listOf (submodule m)` where `m` has a `listOf x` option.
  - If `l` is a recursively flattened list, `length l` must evaluate all the item values. This is probably insignificant, unlike the analogous phenomenon in attrsets, where `attrNames` actually contains useful information, for which it is useful to have quick and recursive access.
- `substSubmodules` is not a great interface. Maybe we should have something more general; something datatype-generic¹, and something that can handle the transmission of "out of band" data up the tree, where `config` or simply the "value" or output of a type is "in band", and `options` (including documentation) and [`checks`](https://github.com/NixOS/nixpkgs/pull/97023) are the only examples I currently know that are "out of band". (I have not tested this design question, but it is somewhat relevant.)

¹: e.g. https://maxhallinan.com/posts/2019/09/17/what-is-datatype-generic-programming/
