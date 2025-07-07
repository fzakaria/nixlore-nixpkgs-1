From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Mon, 07 Jul 2025 12:45:05 +0000
Message-ID: <421115.rc2189974362@nixpkgs.nixlore.dev>
In-Reply-To: <421115.rc2188195680@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.rc2188195680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2189974362
X-GitHub-Login: KAction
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

I see. Okay, I can try to do it this way.
