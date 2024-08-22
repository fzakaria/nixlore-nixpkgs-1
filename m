From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 12:37:28 +0000
Message-ID: <336414.rc1726975984@nixpkgs.nixlore.dev>
In-Reply-To: <336414.rc1726619831@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.rc1726619831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726975984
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

The purpose of `toExtension` is to make `toExtension (final: prev: resultTemplate)`, `toExtension (prev: resultTemplate)`, and `toExtension result` all evaluate to `final: prev: resultTemplate`, which doesn't hold when the result is a function/callable.

Another implementation assumption is that `(final: prev: resultTemplate)` could take `prev` without error, which suggests that the "`prev`-space" is a subset of the "`final`-space." Therefore, the `prev` type is a sub-type of `final`. They are likely to share the same type in Nix Language.
