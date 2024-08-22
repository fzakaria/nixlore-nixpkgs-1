From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 09:51:15 +0000
Message-ID: <336414.rc1726736328@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726736328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,64 @@ rec {
> [...]
> +    `f0`
> +    : The function or non-function to convert to an extending function.
> +
> +    # Type
> +
> +    ```
> +    toExtension ::: (a | a -> a | a -> a -> a) -> a -> a -> a
> +    a = AttrSet & !Function

Good point


> Why are we using `c` instead of `data` here?

- In the argument, in the latter `|` case, `c` could be anything, including a function.
- `c` can be returned by the returned extension function
  - but so can `data`!


```suggestion
    toExtension ::
      (data | b -> data | a -> b -> c) ->
        a -> b -> (data | c)
    where data = ! Callable
```

----

Do you think this is easier to read?

```suggestion
    toExtension ::
      ( data
      | b -> data
      | a -> b -> c
      ) ->
      a -> b -> (data | c)
    where data = ! Callable
```
