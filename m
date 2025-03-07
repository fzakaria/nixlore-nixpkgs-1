From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.attrsets.recurse: init
Date: Fri, 07 Mar 2025 00:26:49 +0000
Message-ID: <387760.c2705239149@nixpkgs.nixlore.dev>
In-Reply-To: <387760@nixpkgs.nixlore.dev>
References: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760#issuecomment-2705239149
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn’t think of a better name than `recurse`, but I don’t think it’s ideal.

Also, this can probably be extended to support _any_ type that `fAttrs` can accept if we don’t hardcode `isAttrs` condition for `isBranch`. Perhaps as a `lib.graphs.recurse`? E.g.
```nix
lib.graphs.recurse
  (f: v: if isAttrs v then mapAttrs f v else if isList v then imap0 f v else …)
  (_: v: isList v && v != [ ] || isAttrs v && v != { } || …)
  (_: v: v)
  [{ foo = [ "bar" ]; baz = [ ]; qux = { }; }]
```

There is also Nix code that uses `builtins.tryEval` _before_ `isAttrs` for `isBranch` function,
https://github.com/NixOS/nixpkgs/blob/07fa717fa18f59aee61213c40ccc38e33f78b7d7/pkgs/by-name/ni/nixos-option/nixos-option.nix#L69-L83
