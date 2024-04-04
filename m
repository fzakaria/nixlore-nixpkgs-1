From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Thu, 04 Apr 2024 07:08:05 +0000
Message-ID: <301039.rc1551047176@nixpkgs.nixlore.dev>
In-Reply-To: <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1551047176
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    hex = mkOptionType {
> +      name = "hex";
> +      description = "hexadecimal number";

Is it really a number if it's in a string?
This might feel like splitting hairs, but it will save some trial and error when the `description` is all available documentation.

```suggestion
      description = "hexadecimal digits string";
```

This also implicitly excludes the prefixes that indicate the start of a hexadecimal number, such as `0x` or `#`.
