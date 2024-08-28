From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:43:20 +0000
Message-ID: <336414.rc1734349001@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734349001
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,77 @@ rec {
> [...]
> +    It bridges the gap between `<pkg>.overrideAttrs`
> +    before and after the overlay-style support,
> +    as well as `config.packageOverrides` and `config.overlays` in `pkgs`.
> +
> +    # Inputs
> +
> +    `f`
> +    : The function or non-function to convert to an extending function.

```suggestion
    : The function or value to convert to an extending function.
```

This looks a little less awkward IMO.

It could be further simplified to "the value", but then we're losing a good hint that it's often a function, so I think "function or value" is best, despite functions being values.
