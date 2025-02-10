From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Mon, 10 Feb 2025 14:14:50 +0000
Message-ID: <364620.rc1949136860@nixpkgs.nixlore.dev>
In-Reply-To: <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1949136860
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1107,6 +1107,49 @@ rec {
> [...]
> +    ```
> +    :::
> +  */
> +  mergeTypes = a: b:
> +    assert isOptionType a && isOptionType b;
> +    let
> +      merged = a.typeMerge b.functor;
> +    in if merged == null then { error = "Cannot merge types"; } else merged;

```suggestion
    in
    if merged == null then
      setType "option-merge-error" { error = "Cannot merge types"; }
    else
      merged;
```
