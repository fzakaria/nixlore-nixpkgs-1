From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lazyDerivation: Support multi-output derivations
Date: Thu, 29 Feb 2024 11:32:40 +0000
Message-ID: <292209.rc1507431774@nixpkgs.nixlore.dev>
In-Reply-To: <292209.rc1506924594@nixpkgs.nixlore.dev>
References: <292209@nixpkgs.nixlore.dev> <292209.rc1506924594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292209#discussion_r1507431774
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -64,18 +77,44 @@ in
> [...]
>          throwIfNot (derivation.type or null == "derivation")
> -          "lazySimpleDerivation: input must be a derivation."
> +          "lazyDerivation: input must be a derivation."
>            throwIfNot
> -          (derivation.outputs == [ "out" ])
> -          # Supporting multiple outputs should be a matter of inheriting more attrs.
> -          "The derivation ${derivation.name or "<unknown>"} has multiple outputs. This is not supported by lazySimpleDerivation yet. Support could be added, and be useful as long as the set of outputs is known in advance, without evaluating the actual derivation."
> +          (derivation.outputs == outputs)

That would work in a technical sense, but consider the case where an output is added in the underlying derivation, such as `dev`. `lazyDerivation` would remove it and cause it to fail as a `buildInputs` item, without any indication as to what happened.

Now I don't think `lazyDerivation` should be used on arbitrary derivations anyway, for reasons like that, but that also means that - usually - users should be able to know the correct list of outputs and have no problem with this restriction.
