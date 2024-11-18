From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Mon, 18 Nov 2024 17:45:22 +0000
Message-ID: <356502.rc1847011059@nixpkgs.nixlore.dev>
In-Reply-To: <356502.patch.d1cb670ee647@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev> <356502.patch.d1cb670ee647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#discussion_r1847011059
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -597,7 +604,10 @@ in rec {
>        (expr "\t${ind}" value)
>      ]) x));
> 
> -  in ''<?xml version="1.0" encoding="UTF-8"?>
> +  in
> +  # TODO: As discussed in #356502, we should do the actual deprecation in a future release cycle.
> +  lib.warnIf (!escape) "Using `lib.generators.toPlist` without escape = true; is deprecated"

If you use backticks, use them consistently :-)

I also think that the semi-colon looks bad.

```suggestion
  lib.warnIf (!escape) "Using `lib.generators.toPlist` without `escape = true` is deprecated"
```

Should the warning say "deprecated since XX.YY`? Not sure if we mention release names in `lib/`.
