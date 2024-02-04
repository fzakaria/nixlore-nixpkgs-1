From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Sun, 04 Feb 2024 15:49:01 +0000
Message-ID: <284551.rc1477347302@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1473565506@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1473565506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1477347302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -613,6 +618,95 @@ rec {
> [...]
> +                    checkedValueDefs
> +                  ).value;
> +              }
> +            else throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
> +        nestedTypes = tags;
> +        functor = (defaultFunctor "attrTagWith") // {
> +          payload = { inherit tags; };
> +          binOp =

Your example looks like a usage of `enum`.
Indeed `attrTag` has that same characteristic, but I don't think this will happen by accident.

Regarding the sameness:
- `enum [str1 .. strn]` is dual to an attrset of values.
- `attrTag ...` is dual to an attrset of functions.
