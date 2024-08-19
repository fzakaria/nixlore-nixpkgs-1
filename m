From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Mon, 19 Aug 2024 06:53:43 +0000
Message-ID: <335110.c2295797567@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295797567
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > using *Array in nix code (with **or without** structured attrs, really...) is not what this was intended for [emphasis added]
> 
> I'm not sure I fully understand the sentiment: with `__structuredAttrs` I read `*Array` variables in Nix as initial values for the hooks, which is maybe not as cool as immutable values, but is valid

My point about the "with structuredAttrs" case is: When you have structuredAttrs, you can just use the non-Array variants with the same result. They are treated as arrays, too. So you don't need `*Array` anymore.

Take the example where we fixed sudo to use structuredAttrs. The fix still left the option with the trailing whitespace in `configureFlagsArray`, but it doesn't need to. It can be joined with `configureFlags` now, no need for `*Array` anymore. (I'll have a commit for that)

So with structuredAttrs, `*Array` is redundant. Without, it's not doing what you'd think it does and is currently only a "preserve whitespace" hack.
