From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:34:28 +0000
Message-ID: <336414.rc1734336374@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734336374
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,77 @@ rec {
> [...]
> +    Convert to an extending function (overlay).
> +
> +    `toExtension` is the `toFunction` for extending functions (a.k.a. extensions or overlays).
> +    It converts a non-function or a single-argument function to an extending function,
> +    while returning a double-argument function as-is.
> +
> +    That is, it takes one of `x`, `prev: x`, or `final: prev: x`,
> +    and returns `final: prev: x`, where `x` is not a function.

```suggestion
    That is, it takes a value of the shape `x`, `prev: x`, or `final: prev: x`,
    and returns `final: prev: x`, assuming `x` is not a function.
```

- value: We're not thinking about expressions.
- where -> assuming: It's not a requirement on `toExpression x`, but a precondition `x ->` the preceding statement.
