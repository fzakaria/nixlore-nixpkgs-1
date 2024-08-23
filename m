From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Fri, 23 Aug 2024 10:23:19 +0000
Message-ID: <336414.rc1728746187@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1728746187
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

> The purpose of `toExtension` is to make `toExtension (final: prev: resultTemplate)`, `toExtension (prev: resultTemplate)`, and `toExtension result` all evaluate to `final: prev: resultTemplate`, which doesn't hold when the result is a function/callable.

This means that `toExtension` is subjectively not a great fit for such a use case, but it doesn't mean that it is incapable of producing a useful result. It can still be used for the only input type that isn't "misclassified", `a -> a -> b`.
It does not mean that the type of the function is less general than it really is.

I think when writing types, we should try to err on the side of being more general, so that we don't mislead users into thinking that a function is not applicable to their use case. There's no way to find or correct that mistake, so I'd rather have them try and fail. That might sound bad but I don't think it's a big deal, because I expect such false positives to be quite rare, especially because we also have documentation for them to judge the function's fitness for their purpose.


> Another implementation assumption is that `(final: prev: resultTemplate)` could take `prev` without error, which suggests that the "`prev`-space" is a subset of the "`final`-space." Therefore, the `prev` type is a sub-type of `final`. They are likely to share the same type in Nix Language.

This is not an intrinsic property of the function, so I don't think it belongs in the type.
For instance, the `extendsWith` function I showed would allow you to merge extensions however you want, changing the next layer (and therefore `final`) to have a wildly different structure, possibly.
