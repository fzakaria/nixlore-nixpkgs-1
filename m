From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Fri, 08 Dec 2023 19:37:07 +0000
Message-ID: <272764.rc1420941706@nixpkgs.nixlore.dev>
In-Reply-To: <272764.rc1419760938@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.rc1419760938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1420941706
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

Hmm I'm really not convinced. It seems undecidable whether something is "positive" or "negative". Even enabling the firewall newly allows `ip` commands to succeed when they didn't before, so you have new features in a way.

In practice, merging with `mkDefault` and co. priorities works well enough. One module setting `true` and the other `false` means the modules are incompatible with each other as is, so either don't use one of them, or make them have a `mkDefault` and co.

I don't think I've ever seen anybody run into an actual problem due to not having `boolByOr`/`boolByAnd` semantics. It really seems that it's only necessary for `allowUnfreePredicate`, due to how it would be impractical to write

```nix
allowUnfreePredicate = pkg:
  if
    builtins.elem (lib.getName pkg) [
      "foo"
    ]
  then
    true
  else
    mkDefault false;
```
