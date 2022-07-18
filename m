From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Mon, 18 Jul 2022 21:26:49 +0000
Message-ID: <295044.c1988794917@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794917
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big project. Can add a bunch of context.

> It is focused on C and Makefiles

It seems that a more minimal "stdenv", say `unixenv`, could loosen this. `stdenv` would become `unixenv` + some C/UNIX tools.

A minimal alternative to stdenv would satisfy the needs for minimal shell derivations as well.

 - Brief mention: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-1061574060


> Derivation attributes are stringified and turned into environment variables

Mentioned this in structuredAttrs PR: to solve not just the stringification (goal of structuredAttrs) but tackle as well the design problem that unrecognized attrs are turned into environment variables.

- Brief mention: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r909504287


> Build phases are finnicky to override

User interface can be simplified:

 - https://github.com/NixOS/nixpkgs/issues/175605


> Source and patches are directly coupled with the builder

Also there's a divide between sources+patches and sources+filters.

CA-derivations blurs the line between eval-time source filtering and build-time source filtering, though we'll want to keep source filtering in order not to be strict in huge subdirectories that are ignored. Ideally we'll unify these concepts.

Source filtering itself should be improved as well
 -  https://github.com/NixOS/nixpkgs/pull/112083
      - new operations
      - redefinition of source to include "focus" (what to `cd` into)

> Multitude of ways to specify build inputs

Referring to the input roles required for cross compilation?
Seems to be more an implementation problem.

Solving "Derivation attributes are stringified and turned into environment variables" somewhat reduces this as well.

> Probably more

RFC92 fundamentally decouples package-ness from derivation-ness: only the first derivation exists at eval time, whereas the outputs come from the produces derivation.

 - Illustration: https://github.com/NixOS/rfcs/pull/92#discussion_r671741003

Defining "package" (as an attrset that goes beyond the derivation itself)

 - Proposed definition: https://github.com/NixOS/nix/issues/6507
