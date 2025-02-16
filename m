From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a function `lib.not` or `lib.trivial.not`
Date: Sun, 16 Feb 2025 12:25:44 +0000
Message-ID: <382289.c2661408668@nixpkgs.nixlore.dev>
In-Reply-To: <382289@nixpkgs.nixlore.dev>
References: <382289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382289#issuecomment-2661408668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't work.

My mistake. I might have misunderstood the intent.

How about a `compose` function then to take care of the function-ness?

```nix
nix-repl> compose = f: g: a: (f (g a))

nix-repl> not = a: !a

nix-repl> compose not (lib.all isNull) [ null ]
false

nix-repl> compose not (lib.all isNull) [ null 1 ]
true

nix-repl> compose not (lib.any (compose not isNull)) [ null ]
true

```

This way the function handling is explicit, which helps readers, as well as improving type inference (e.g. `nil` language server)
