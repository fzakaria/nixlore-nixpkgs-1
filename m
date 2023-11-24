From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Fri, 24 Nov 2023 18:32:08 +0000
Message-ID: <269552.rc1404584620@nixpkgs.nixlore.dev>
In-Reply-To: <269552.patch.013a0a1357c4@nixpkgs.nixlore.dev>
References: <269552@nixpkgs.nixlore.dev> <269552.patch.013a0a1357c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269552#discussion_r1404584620
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -883,7 +883,7 @@ rec {
>      recursiveUpdateUntil (path: lhs: rhs: !(isAttrs lhs && isAttrs rhs)) lhs rhs;
>  
>  
> -  /* Returns true if the pattern is contained in the set. False otherwise.
> +  /* Recursively match that all values in pattern exactly matches attrs.

How about this:

```suggestion
  /*
    Recurse into every attribute set of the first argument and check that:
    - Each attribute path also exists in the second argument.
    - If the attribute's value is not a nested attribute set, it must have the same value in the right argument.
```
