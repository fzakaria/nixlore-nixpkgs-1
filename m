From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lazyDerivation: Support multi-output derivations
Date: Tue, 05 Mar 2024 16:31:23 +0000
Message-ID: <292209.rc1513135872@nixpkgs.nixlore.dev>
In-Reply-To: <292209.rc1506924594@nixpkgs.nixlore.dev>
References: <292209@nixpkgs.nixlore.dev> <292209.rc1506924594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292209#discussion_r1513135872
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

I've added an explanatory comment in the code.
