From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 06 Jul 2025 11:20:17 +0000
Message-ID: <421115.rc2188195680@nixpkgs.nixlore.dev>
In-Reply-To: <421115.patch.2a9a83e489e8@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.patch.2a9a83e489e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2188195680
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

Hmm, wouldn't it make sense to remove the usage of the `ATTRIBUTE_REPRODUCIBLE` macro in `timezone/zic.c` & `timezone/zdump.c`?

It seems as if the problem got solved on 2.41 and that way, we'd immediately notice that this fix is obsolete by having a failing patch phase.
