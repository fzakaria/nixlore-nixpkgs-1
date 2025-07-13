From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 13 Jul 2025 18:28:52 +0000
Message-ID: <371092.rc2203487090@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2202499026@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2202499026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2203487090
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -274,12 +274,17 @@ let
>        "--with-gnu-as"
>        "--without-gnu-ld"
>      ]
> +    ++ lib.optional (lib.elem targetPlatform.libc [
> +      # mlibc doesn't support libsanitizer yet.
> +      # libsanitizer is extremely fragile, it breaks regularly even on glibc.

I'd prefer that, thanks.
