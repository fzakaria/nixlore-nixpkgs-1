From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 10:34:37 +0000
Message-ID: <371092.rc2187079907@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187031251@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187031251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187079907
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -127,11 +127,18 @@ let
> [...]
> +              "musl"
> +              "uclibc"
> +            ])
> +            [
> +              # libsanitizer requires netrom/netrom.h which is not
> +              # available in uclibc.
> +              "--disable-libsanitizer"
> +            ]

That comment is only for uclibc. mlibc also doesn't support libsanitizer for other reasons, it was working without this but upstream devs told me it would cause issues in the future if I do not disable it. I do not know why musl doesn't support it.
