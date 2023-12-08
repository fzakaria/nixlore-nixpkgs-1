From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.boolByOr: init
Date: Fri, 08 Dec 2023 00:49:07 +0000
Message-ID: <272764.rc1419805582@nixpkgs.nixlore.dev>
In-Reply-To: <272764.rc1419760938@nixpkgs.nixlore.dev>
References: <272764@nixpkgs.nixlore.dev> <272764.rc1419760938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764#discussion_r1419805582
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

I think combined process capability flags are a good candidate for the type. A service may have a set of security capabilities that should encompass all processes in that service.

Example:
- system default policy for any service: `cap.SYS_NET = mkDefault true;`, `cap.SYS_CHOWN = mkDefault false;`
- each programs sets its requests, both positive (need capability) as well as negative (do not need default capability):
  - program A: `cap.SYS_NET = false;`, `cap.SYS_CHOWN = false;`
  - program B: `cap.SYS_NET = false;`, `cap.SYS_CHOWN = true;`

`SYS_NET` shows the relevance of priorities, whereas `SYS_CHOWN` shows the need for `boolByOr`.

So I think it makes sense as a first class type.
