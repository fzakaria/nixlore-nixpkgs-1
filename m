From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: mkPackage: init
Date: Sun, 19 Jan 2025 22:44:12 +0000
Message-ID: <371613.c2601051653@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613#issuecomment-2601051653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TomaSajt, and thank you for opening this PR!

I've also done some work on replacing `mkDerivation`, which you can find primarily in
- https://github.com/NixOS/nixpkgs/pull/295378
- https://github.com/NixOS/nixpkgs/pull/296769
  - and linked issues/PRs

Perhaps we could collaborate on this effort?

I would like to reserve the name `mkPackage` for a function that can be used without implicitly creating a derivation, so that it corresponds to the [package attrset definition](https://nix.dev/manual/nix/2.25/glossary#package-attribute-set).
Other than that, I think the approach of explicitly incorporating `pkgsOn*` into the package an interesting approach. I hadn't tried to change anything about cross compilation in my PR, relying on a "synthetic" `callPackage` call to do the splicing under the hood.
That works fine, but it would be interesting to explore alternatives.
What is your reasoning for this approach? Did it achieve the intended effect?

Another significant difference I see is that your layers aren't auto-appended. At first sight, this seems to resemble (and improve on) the status quo, where we have ad hoc functions in various places that transform an attrset until it fits into `derivation`. In my PR, I'm doing something similar, but I make the layers modify a private attrset (`this` or `old`), which then typically contains attributes that more or less group the input to each layer. With this approach, you get a bit more flexibility, as multiple layers can contribute to the same intermediate attrset (e.g. `setup` containing the typical `setup.sh` variables associated with `mkDerivation`). This way, you could have two language integrations in the same derivation, for example. It provides a more NixOS-like experience, in the limited sense that when comparing layers and modules, layers can also affect multiple layers in a fairly declarative way. (Just no automatic merging, except `//` at the root)

> not part of stdenv 

In #296769, `stdenv` is also just `deps.stdenv`, so they seems to be similar in this regard.

> * you now override package inputs through `.overrideAttrs` instead of `.override`

Seems quite similar. Did you work with dream2nix by any chance? I've discussed a pattern that almost forces indirections through deps with @DavHau, but I think all three of us ended up doing something a bit simpler, and that's probably fine for Nixpkgs, because you're usually pulling from `pkgs` anyway, and not in addition to something different like a flake. Might still be interesting perhaps:
- https://github.com/DavHau/drv-parts/pull/10#pullrequestreview-1227629869


> * currently `finalAttrs` IS the `finalPackage`

This only works when you forward the arguments as package attributes like `mkDerivation` does, but that creates uncertainty around what the interface of a package really is.


>     * this means you don't need to worry about `callPackage` pulling in unwanted stuff that has a name clash with your input anymore

Was this a problem? Maybe I misunderstood.



> you now override package inputs through `.overrideAttrs` instead of `.override`

I've preserved both methods and they basically behave the same way, except without the abstraction-destroying workaround where `callPackage` changes `overrideAttrs` to preserve `override`. This is where having a single fixpoint really matters.
