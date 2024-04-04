From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 09:29:07 +0000
Message-ID: <301472.c2036669197@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2036669197
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some examples in `haskell.lib` are
> 
> * `doCheck` and `dontCheck`, in which case the last one wins
> * `buildFromSdist`, creates a copy of the package, modifies it, and uses it as the `src`. The state of the copy depends on the order; only preceding operations are included.

OK. I see your point.
In an ideal world, all packages are drv-parts, all configurations are module system, we would not need mergeable `apply`, then we can remove `apply` as an anti-pattern as @infinisil mentioned.

Unforunately given that `nixpkgs` still includes more packages than `dream2nix`. We still live in a world mixed of modules and overrides, we still need a way to apply a patch in the module system.

@roberth you said "That doesn’t mean that we shouldn’t have it. In fact by having them, we have a good place to document why they are the way they are, and that they’re a last resort."
