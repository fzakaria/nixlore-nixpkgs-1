From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 06 Aug 2025 18:06:25 +0000
Message-ID: <409797.rc2257915102@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2257915102
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -484,4 +489,226 @@ rec {
> [...]
> +  */
> +  cpeFullVersionWithVendor = vendor: version: {
> +    inherit vendor version;
> +    update = "*";
> +  };
> +
> +  /**
> +    `tryEval` version of [`lib.meta.cpePatchVersionInUpdateWithVendor`](#function-library-lib.meta.cpePatchVersionInUpdateWithVendor). If `cpePatchVersionInUpdateWithVendor` succeeds, returns an attribute set with `success` set to `true` and `value` set to the result. Otherwise, `success` is set to `false` and `error` is set to the string representation of the error.

```suggestion
    Alternate version of [`lib.meta.cpePatchVersionInUpdateWithVendor`](#function-library-lib.meta.cpePatchVersionInUpdateWithVendor) that allows the error to be caught.
    If `cpePatchVersionInUpdateWithVendor` succeeds, returns an attribute set with `success` set to `true` and `value` set to the result.
    Otherwise, `success` is set to `false` and `error` is set to the string representation of the error.
```

Since it doesn't match `tryEval` anymore. Also using one line per sentence (no need to make the whole diff this way, but would be great for future changes)
