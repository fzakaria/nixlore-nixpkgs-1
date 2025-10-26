From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 26 Oct 2025 09:23:19 +0000
Message-ID: <422272.c3448255821@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3448255821
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is perfectly possible to create recursive types without `either`.

Sure, if you effectively reimplement `either`. Any recursive type that doesn't either use or reimplement `either` is rather useless and possibly broken. For example, `let type = types.attrsOf type;` is recursive without either, but it's pretty useless, the only type allowed is attsets. Or `let type = listOf type;`, where all you can do is nest lists, without any other type. Perhaps you can do something gimmicky with that, but it's not a type that's going to see any practical use.

> Since we cannot know know what type-trees exist, should be considered a breaking change in its current form.

That's why always recursing in `getSubOptions` would be a breaking change. But this PR proposes a limited recursion. Recursing just into `either` or `submodule` should always be safe to do, because if it hits infinite recursion with just that then the type is already broken, as I've explained in previous comments.

> Track recursion depth and abort once it reaches some `limit`

We can't do that without rewriting how `getSubOptions` works. But it's also unnecessary with the current approach. We'd only need to do something like that if we were going to make `either` unconditionally recurse in `getSubOptions`.

> Introduce a new either type

The only reason to do this is to allow for unconditional recursion in this new type. And I am tempted to do that simply to allow the `tor` module to use that new type to fix the documentation on the few options that remain undocumented after this PR. The name I'd use for this is `either'`.
