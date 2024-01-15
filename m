From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Mon, 15 Jan 2024 20:38:50 +0000
Message-ID: <274179.r1822230793@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#pullrequestreview-1822230793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> There's a lot of use cases within nixpkgs where we use `callPackage` when we don't really want to add a `.override` or `.overrideDerivation` method (because mkOverride is universally called) to the resulting attr set.

The point of `.override` is to be able to override the auto-provided arguments. It doesn't relate specifically to derivations. It's also useful on non-derivations.

`.overrideDerivation` however does relate specifically to derivations. But if that's a problem, I think the fix should be to only conditionally add that attribute if it's a derivation, as is already done for the `.overrideAttrs` attribute:

https://github.com/NixOS/nixpkgs/blob/5be2ce477a14eefe0ce37b3942c575ba80af1985/lib/customisation.nix#L108-L114

> Some examples:
> * Package sets
> * non-derivation AttrSets in general

There's also `pkgs.callPackages` for package sets.
And `callPackage` works for non-derivation attrsets too (see above).

With that, I'm not convinced that we really need something like `callFunction`.

Naming discussion I typed out before I realised the above
I'm not sure about this name. While I'm not a fan of `callPackage` either, we should at least stay consistent.

`callPackage` in particular _returns_ an overridable "thing", typically a function both taking packages as attribute arguments and returning a package. Though it doesn't have to be packages, and in particular `callPackage` is also sometimes used for _functions_, for example the fetchers: https://github.com/NixOS/nixpkgs/blob/5be2ce477a14eefe0ce37b3942c575ba80af1985/pkgs/top-level/all-packages.nix#L1016.

By that logic, `callFunction` would be specifically for returning functions, such as these fetchers. "function" doesn't distinguish it from `callPackage`, because both use functions as the input.
