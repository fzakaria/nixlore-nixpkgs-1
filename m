From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 23:56:23 +0000
Message-ID: <272764.rc1419779725@nixpkgs.nixlore.dev>
In-Reply-To: <272764.rc1419760938@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.rc1419760938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419779725
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -275,6 +275,22 @@ rec {
> [...]
> +          (result: def:
> +            # We don't need to worry about ||'s short-circuit behavior influencing strictness,
> +            # because def.value is always evaluated before anyways
> +            result || def.value
> +          )
> +          false
> +          defs;
> +    };

I am a bit worried about backwards compat if we had something like `bool = boolWith { bias = null; }`, since the `name` of the type would change (unless we did `name = if bias == null then "bool" else "bool-with-${bias}"`). Though I guess the name shouldn't really influence anything, probably..

Other than that, I'm not sure if we'll ever even need the AND-based variant. Even the OR-based one here is a bit dubious. It's probably only really necessary because of the `functionTo bool` of `allowInsecurePredicate`, which we should actually be replaced with [RFC 127](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md) instead anyways.

Actually considering that, it might make the most sense to declare this boolean type just locally in `pkgs/top-level/config.nix`. I don't know of any other use cases of it.
