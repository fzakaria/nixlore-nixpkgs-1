From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Fri, 23 Aug 2024 13:00:00 +0000
Message-ID: <336414.rc1728932133@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1728932133
X-GitHub-Login: ShamrockLee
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

Considering the current implementation, the most general input and output that won't cause type error would be

```suggestion
    toExtension ::
      b' -> Any -> Any -> b'
    or
    toExtension ::
      (a -> b') -> Any -> a -> b'
    or
    toExtension ::
      (a -> a -> b) -> a -> a -> b
    where b' = ! Callable

    Set a = b = b' = AttrSet & ! Callable to make toExtension return an extending function.
```

@roberth, What do you think about this version?
