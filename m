From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add mergeTypes, a commutative type merger
Date: Thu, 10 Oct 2024 21:44:58 +0000
Message-ID: <346674.rc1796133326@nixpkgs.nixlore.dev>
In-Reply-To: <346674.patch.d1a90d9dc60b@nixpkgs.nixlore.dev>
References: <346674@nixpkgs.nixlore.dev> <346674.patch.d1a90d9dc60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346674#discussion_r1796133326
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -80,10 +80,42 @@ rec {
> [...]
> +    ```
> +    mergeTypes :: AttrSet -> AttrSet -> AttrSet
> +    ```
> +
> +    # Arguments
> +
> +    - [t1] first type to merge
> +    - [t2] second type to merge

While this isn't getting rendered just yet, let's make it already adhere to the standard section structure, see e.g. [here](https://github.com/NixOS/nixpkgs/blob/dd3a11f70d293a5330db4bf104325423e4daa630/lib/attrsets.nix#L17)

```suggestion
    # Arguments
    
    `t1`
    
    : first type to merge
    
    `t2`
    
    : second type to merge
    
    # Type

    ```
    mergeTypes :: AttrSet -> AttrSet -> AttrSet
    ```

    # Examples
    :::{.example}
    ## `lib.types.mergeTypes` usage example
    ```nix
    mergeTypes (enum [ "first" ]) (enum [ "second" ])
    => enum [ "first" "second" ]
    ```
    :::
```
