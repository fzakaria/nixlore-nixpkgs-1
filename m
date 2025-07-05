From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 20:08:25 +0000
Message-ID: <371092.rc2187658230@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187031531@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187031531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187658230
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -274,6 +281,7 @@ let
>        "--with-gnu-as"
>        "--without-gnu-ld"
>      ]
> +    ++ lib.optional (targetPlatform.libc == "mlibc") "--disable-libsanitizer"

Oh I don't know what I was thinking when I said that. musl appears to be adding `--disable-libsanitizer` for all builds just like mlibc. That condition appears to only be for deduplicating the flag. This also made me notice that this flag is being passed twice on mlibc. I think I can remove them from `crossConfigureFlags` as `configureFlags` is applied to all builds? It would also get rid of the ambiguity with the uclibc comment.
