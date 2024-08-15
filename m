From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix env pass through with structured attrs
Date: Thu, 15 Aug 2024 16:13:37 +0000
Message-ID: <334772.c2291623549@nixpkgs.nixlore.dev>
In-Reply-To: <334772@nixpkgs.nixlore.dev>
References: <334772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334772#issuecomment-2291623549
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stdenv.mkDerivation drv.drvAttrs

`drvAttrs` is a _package attribute_ that is added by `derivation` and although unfortunately it isn't documented, its purpose is to be a valid argument for `derivation`.
When we're talking about normal packages (ie no messing around with `.outputs` and its corresponding attrs; no multi-derivation packages as in https://github.com/NixOS/nix/issues/6507), I am pretty sure that by now many user expressions expect `drvAttrs` to contain the exact parameters that make up the `.drv` file.
In other words, `drvAttrs` does exactly what it should.


So what to do instead?
I'm not entirely sure what the best approach is, but I wouldn't mind a `pkg.mkDerivationAttrs` attribute, or even better `pkg.internals.mkDerivationAttrs`, because dumping all implementation details into the main attrset is bad for discoverability and expectation management. I'm sure we'll have more a lot more stuff to put into `internals`.

Another option that's less "invasive" perhaps, is to add a function like `stdenv.unDerivation`, removing the attributes that are already in `env`, with the goal that `stdenv.mkDerivation args == stdenv.mkDerivation (stdenv.unDerivation (stdenv.mkDerivation args))` for all possible `args` or some large set of sensible `args`.

------

For context, I should note that I intend to use `drvAttrs` in https://github.com/NixOS/nixpkgs/pull/330822 which to be fair isn't merged, but it is a crucial ingredient for it. `drvAttrs` reflects the low level "derivation" interface between Nix and the world, where breaking changes are effectively forbidden, whereas Nixpkgs can actually make breaking changes to `mkDerivation` without much trouble.
Emulating the derivation environment setup part of Nix is only ok because the derivation interface is very stable (and not just ok but good because nix-shell is effectively unfixable as part of Nix).

It's not the only reason to preserve the meaning of `drvAttrs`, but it shows the value of it.
