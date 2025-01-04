From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Sat, 04 Jan 2025 12:04:54 +0000
Message-ID: <369146.c2571268388@nixpkgs.nixlore.dev>
In-Reply-To: <369146@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#issuecomment-2571268388
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is, I think, `f: attrs: concatLists (attrValues (mapAttrs f attrs))`?

I am completely unfamiliar with the underlying implementation, but I think this would allocate an extra attrset and a list? If so, this defeats the point here, see below.
Otherwise, `mapAttrsToList` could also be `f: attrs: attrValues (mapAttrs f attrs)`, but it isn't.

> Should we be aiming for giving a name to all combinations of `builtins` primitives like this below some size? If not, what's the argument for why this combination gets special treatment? (I'm not presupposing that there isn't one; I'd just like to understand what you have in mind.)

So the rationale is efficient map-filter over an attrset into a list (it's probably useful for other things, but that's the main use-case). This takes advantage of empty and one-element lists being stored efficiently, while `filterAttrs` before or `filter` after `mapAttrsToList` costs an extra allocation. This causes comparable gc churn to just `mapAttrsToList`.
This construct was suggested by @bb010g so I'll defer to her for more technical details.

I'd love to call this `mapFilterAttrsToList` if it was possible to expose an interface that matches the name, but nix doesn't have an option type.
Either way, I now see that amending  the doc comment to explain the primary use-case would be valuable.
