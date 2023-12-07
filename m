From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 23:23:09 +0000
Message-ID: <272764.rc1419761550@nixpkgs.nixlore.dev>
In-Reply-To: <272764.rc1419760938@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.rc1419760938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419761550
X-GitHub-Login: roberth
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

`bias = "quorum";` => chaos actually. Use `mkMerge` `replicate` to win.
:clown_face:
