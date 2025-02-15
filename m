From: "ModProg" <ModProg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a function `lib.not` or `lib.trivial.not`
Date: Sat, 15 Feb 2025 21:54:35 +0000
Message-ID: <382289.c2661120216@nixpkgs.nixlore.dev>
In-Reply-To: <382289@nixpkgs.nixlore.dev>
References: <382289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382289#issuecomment-2661120216
X-GitHub-Login: ModProg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > `notAll = not builtins.all;`
>
> This doesn't work.
```nix
nix-repl> not = let not = a: if builtins.isFunction a then (b: not (a b)) else !a; in not

nix-repl> fun = a: b: c: a > b && b > c

nix-repl> notFun = not fun

nix-repl> notFun 1 2 3
true

nix-repl> notFun 3 2 1
false

nix-repl> not fun 1 2 3
true

nix-repl> notAll = not builtins.all

nix-repl> notAll (x: x<3) [1 2 2]
false

nix-repl> notAll (x: x<3) [1 2 3]
true

nix-repl>

```
