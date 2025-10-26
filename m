From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 26 Oct 2025 10:06:12 +0000
Message-ID: <422272.c3448328331@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3448328331
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It is perfectly possible to create recursive types without `either`.
> 
> Sure, if you effectively reimplement `either`. Any recursive type that doesn't either use or reimplement `either` is rather useless and possibly broken. For example, `let type = types.attrsOf type;` is recursive without either, but it's pretty useless, the only type allowed is attsets. Or `let type = listOf type;`, where all you can do is nest lists, without any other type. Perhaps you can do something gimmicky with that, but it's not a type that's going to see any practical use.

I can see how you'd think this when dealing with fairly primitive types.

With submodules you can have fairly useful recursive types, where a sub-option or freeformType re-uses an outer type recursively. E.g.: https://github.com/nix-community/nixvim/blob/ecb75f49d10fe2823b0822e4e95e53f80e426742/docs/modules/page.nix#L12-L23

I imagine `attrTag` and other non-trivial types may have useful cases for recursion.

> What would you actually expect for generated documentation for a type like this? Because it looks to me like generating documentation for this type should produce an infinite amount of docs, as it needs to document not just `child`, but `child.child`, and `child.child.child`, and `child.child.child.child`, and `child.child.child.child.child`, etc.

Correct. That example would need the sub-options to be declared with `visible = "shallow"` to be useful.

> This type is not the sort of infinite type we've been talking about so far. This type is not going to hit a recursion loop when evaluating `getSubOptions`, but I would expect documentation generation to end up trying to walk the option tree forever.

Given `getSubOptions` is primarily intended[^1] as a way for documentation to get sub-options (or at least, a representation of the sub-options suitable for documentation), I'm not sure the distinction you're drawing is especially useful. The docs walking the option tree forever _is_ the main infinite recursion scenario I'm concerned about.

[^1]: Note, for example, submodule sub-options are not necessarily the exact same options you see in a "real" configuration eval; they come from a limited eval that only includes modules embedded into to the submodule-type itself. Therefore, they exclude any modules added via option-definitions. You'll notice this subtlety if you try to inspect the sub-options' `definitions`. They also have a potentially different `prefix`, producing a potentially different option `loc`.

> The only reason to do this is to allow for unconditional recursion in this new type. [...] The name I'd use for this is `either'`.

Maybe we do need a new type to have general recursion support. Incidentally, nixvim has been using an overlay that replaces `either` with one that supports recursive sub-options.

I don't think `either'` is a good name, though. Perhaps `eitherRec` or `recursiveEither` better convey its purpose. Or an `eitherWith {}` that takes configuration settings and is used to construct the general-use `either`. We'd also want to consider how this affects `oneOf`.
