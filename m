From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Thu, 11 Jul 2024 13:51:56 +0000
Message-ID: <323549.rc1674056956@nixpkgs.nixlore.dev>
In-Reply-To: <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.patch.78b78bdb392e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1674056956
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,49 @@ rec {
> [...]
> +        http.port = 80;
> +      }
> +    ]
> +    => [ 53 ]
> +    ```
> +
> +    :::
> +  */

```suggestion

    # Strictness

    If all of your list is used, and it has no recursion between items, ignore this section.

    Like `filterAttrs`, this function is strict in the items, which means that unlike e.g. `map`, `filterMap` can only return after evaluating each item.
    This can be a problem when accessing list items by index or with `head`, in situations where not all items are well defined, or when a list item is defined in terms of another list item in a strict manner.

  */
```

Probably more relevant for `filterAttrs` anyway, but in case it helps someone.
