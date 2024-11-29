From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom: 1.3.0 -> 1.4.0
Date: Fri, 29 Nov 2024 13:08:28 +0000
Message-ID: <330581.rc1863503618@nixpkgs.nixlore.dev>
In-Reply-To: <330581.rc1863495285@nixpkgs.nixlore.dev>
References: <330581@nixpkgs.nixlore.dev> <330581.rc1863495285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330581#discussion_r1863503618
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -23,14 +23,17 @@ stdenv.mkDerivation rec {
> [...]
> +      # The patch that removes this (broken) support only made it into the 1.3.0 release, seemingly by mistake, and the relevant code has been essentially untouched since.
> +      # We cherry-pick the upstream patch from 1.3.0, though amended to reference the relevant bug in the error message, rather than requesting the user email upstream.
> +      # https://ticket.coreboot.org/issues/370
> +      # https://review.coreboot.org/c/flashrom/+/68824
> +      ./0001-sb600spi.c-Drop-Promontory-support.patch
> +    ]
> +    # Darwin's memcpy is a macro, and requires braced initializer lists to be parenthesized
> +    ++ lib.optional stdenv.isDarwin ./0002-tests-erase-parenthesize-braced-initializer.patch;

Also, we try to avoid conditional patch applications where there isn't a strong reason for them to be conditional, because it makes it harder to notice when they need to be updated.  In this case, there's no harm to other platforms from applying this patch unconditionally.
