From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Mon, 17 Jun 2024 10:07:46 +0000
Message-ID: <296769.c2172957256@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2172957256
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the next step is to try and convert an existing `generic-builder.nix` to use this, without trying to change the data model - ie preserve all the nasty `removeAttrs` and `//` operations on the recipe function (the "user"-provided function), so that the packaging logic is 1:1 compatible, or at least very close.
- Feasible to actually migrate
- No "improved" data model for users (but a path towards that maybe?)
- Can fix overriding composition complexity and bugs

Steps
1. Extract functions from `generic-builder.nix` that perform the attribute manipulation, not including calls to `.override*` or `lib.customisation`. (as previously suggested by @Ericson2314)
2. Create a new function that calls `lib.encapsulate` and uses those functions to achieve the same wiring.
3. Try instantiating the applicable packages with it, see if anything breaks.
4. (Optional) Create a variation of the function that also includes the layer with `deps` to replace `callPackage` and fix the `override`/`overrideAttrs` interaction.
   This will require package to make a change at the top of the file, e.g.
   `{ mkLangDerivation, foo, bar }: mkLangDerivation { ... }`
   -> `{ mkLangDerivationWithDeps }: mkLangDerivationWithDeps ({ foo, bar }: { ... })`
