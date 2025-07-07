From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Mon, 07 Jul 2025 08:37:41 +0000
Message-ID: <421115.rc2189373215@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2188195680@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2188195680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2189373215
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -162,6 +162,13 @@ stdenv.mkDerivation (
> [...]
>          EOF
> +      ''
> +      # For some reason, with gcc-15 build fails with the following error:
> +      #
> +      #     zic.c:3767:1: note: did you mean to specify it after ')' following function parameters?
> +      #     zic.c:3781:1: error: standard 'reproducible' attribute can only be applied to function declarators or type specifiers with function type []
> +      + ''
> +        substituteInPlace timezone/private.h --replace-fail "[[reproducible]]" ""

The only use of `[[reproducible]]` is

```c
#  define ATTRIBUTE_REPRODUCIBLE [[reproducible]]
```

Now, this macro also exists in 2.41, but commit 1b171c942ea066c08a1e5aefb977e35da08ed291 seems to have removed the wrong usage which currently means that the replacement would fail on 2.41 so we make sure to not disable `[[reproducible]]` by accident in future use.
