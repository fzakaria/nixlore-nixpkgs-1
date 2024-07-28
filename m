From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 03:43:17 +0000
Message-ID: <330563.c2254331042@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2254331042
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still leaning towards banning escaping-with. Not only is the `version` in `meta` case specifically relevant, but also if you have the same name in two package sets, it may not be clear to the users that in the below code:

```nix
{ foo, bar, someBuilder, pythonPackages }:
someBuilder {
  # ...
  someList = with pythonPackages; [ bar baz ];
}
```

`bar` will never come from `pythonPackages` even if `pythonPackages.bar` exists, because there is some binding `bar` already in scope that takes precedence.

If we still want `with`, it's better to explicitly write:

```nix
{ foo, bar, someBuilder, pythonPackages }:
someBuilder {
  # ...
  someList = (with pythonPackages; [ baz ]) ++ [ bar ];
}
```

And of course if we instead want to get `bar` from `pythonPackages`, we wouldn't use `with`.

IMO we should not permit constructs that invite confusion and make the code harder to read (since the human reading it has to do the "eval", not just "parsing"). I'd rather make the computers do that work where we can.
