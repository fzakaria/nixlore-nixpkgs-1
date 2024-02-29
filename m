From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixops_unstable to nixops_unstable_minimal.withPlugins migration + update
Date: Thu, 29 Feb 2024 02:15:42 +0000
Message-ID: <292099.rc1506911386@nixpkgs.nixlore.dev>
In-Reply-To: <292099.rc1506805780@nixpkgs.nixlore.dev>
References: <292099@nixpkgs.nixlore.dev> <292099.rc1506805780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292099#discussion_r1506911386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -73,7 +81,7 @@ in
>          throwIfNot (derivation.type or null == "derivation")
>            "lazySimpleDerivation: input must be a derivation."
>            throwIfNot
> -          (derivation.outputs == [ "out" ])
> +          (derivation.outputs == outputs)
>            # Supporting multiple outputs should be a matter of inheriting more attrs.
>            "The derivation ${derivation.name or "<unknown>"} has multiple outputs. This is not supported by lazySimpleDerivation yet. Support could be added, and be useful as long as the set of outputs is known in advance, without evaluating the actual derivation."

Separated into https://github.com/NixOS/nixpkgs/pull/292209

(yes, it's a different PR number)
