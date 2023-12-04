From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: finalAttrs.doCheck -> finalAttrs.finalPackage.doCheck
Date: Mon, 04 Dec 2023 12:40:40 +0000
Message-ID: <271241.c1838554337@nixpkgs.nixlore.dev>
In-Reply-To: <271241@nixpkgs.nixlore.dev>
References: <271241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1838554337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fix the underlying issue?

A redesign of `mkDerivation`, under a new name. This is a hard problem because of the requirements
- stay as close as possible to the `mkDerivation`
- share as much implementation as possible with `mkDerivation`. A piece of the puzzle is to expose the currently (badly) encapsulated logic by refactoring `mkDerivation` into
  - a simple transformation of attributes (mkDerivation arguments to derivation arguments)
  - a `mkDerivationOverridable` that deals with adding the (legacy?) `overrideAttrs` and wrapping the outputs to resemble the expected package
  - a short and sweet `mkDerivation` that pulls it all together
- try to be future proof with RFC 92, and multi-derivation packages, both of which change the concept of a package attrset to be properly distinct from the derivations that build it
- not use the module system because the Nixpkgs graph is big enough that we care about performance penalties, even if they're only constant-factor
- incorporate module system ideas without the feature creep of wanting to do all the things we know we could do because of the module system
   - must have: a hierarchy of approximately two levels, corresponding to the attribute sets that exist at each "stage" of package construction. As an example, see e.g. https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1835219430

Note to self: put these two comments under a new issue to further discuss such a design, because this is starting to go off-topic, especially possible responses, and ping the Nixpkgs architecture team.
