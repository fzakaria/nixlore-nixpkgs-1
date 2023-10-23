From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 00:48:41 +0000
Message-ID: <262721.c1774259949@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1774259949
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW why isn't strictDeps on-by-default at this point?

It was too much work and is even more work now :sweat: 

2018

```
$ gco 330ca731e88ec015181c43d92ae8f7c77cf0226a
HEAD is now at 330ca731e88e treewide: Get rid of all uses of crossConfig
$ fd --type f "\.nix" | rg --invert-match "python-modules" | xargs rg --files-without-match  "strictDeps|buildRust|buildGo|buildCrystal" | wc -l
10482
```

2023

```
$ fd --type f "\.nix" | rg --invert-match "python-modules" | xargs rg --files-without-match  "strictDeps|buildRust|buildGo|buildCrystal" | wc -l
20373
```


Many out-of-tree `mkShell` invocations will break because almost everyone uses the `packages` arg (which was only introduced in 2021 https://github.com/nixos/nixpkgs/commit/c6b62f2381571cc83c6c32ef4984fabcbb4ca892)
https://github.com/search?q=lang%3Anix+mkShell+%2Fpackages+%3D%2F+NOT+is%3Afork&type=code
The current default could be added explicitly to mkShell `strictDeps = if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform`

Not to mention all the out-of-tree mkDerivation calls
https://github.com/search?q=%2FmkDerivation%2F+NOT+is%3Afork+NOT+path%3A%2F%5E%28nixpkgs%7Cpkgs%29%5C%2F%2F&type=code
46.8K :cold_sweat:
