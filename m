From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwanted boilerplate: finalAttrs.finalPackage.doCheck
Date: Mon, 11 Mar 2024 11:25:53 +0000
Message-ID: <272978.c1988220852@nixpkgs.nixlore.dev>
In-Reply-To: <272978@nixpkgs.nixlore.dev>
References: <272978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272978#issuecomment-1988220852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no clean fix for this problem.
Technically, we could "make an exception" and set `doCheck` to the in-derivation value in `finalAttrs`, but I find this too ad-hoc. `mkDerivation`'s implementation is already massively complex, and adding more rules like that would be unsustainable.

Instead I propose that we call things what they are (literally) and lean into the fact that a package isn't constituted by a single attribute set.
- See https://github.com/NixOS/nixpkgs/issues/273815

If a proposal like that were implemented, the naming automatically becomes more sensible, e.g. `finalAttrs.finalPackage.doCheck` would become `this.drvAttrs.doCheck`.
That said, it would still take knowledge to use `this.drvAttrs.doCheck` instead of, say, `this.mkDerivationArgs.doCheck`, so some more reorganization may be desirable; not just keeping the non-overriding core of `mkDerivation` around in this new packaging function.
