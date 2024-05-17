From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Fri, 17 May 2024 07:21:41 +0000
Message-ID: <311764.rc1604464910@nixpkgs.nixlore.dev>
In-Reply-To: <311764.rc1602789578@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.rc1602789578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1604464910
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -138,7 +138,10 @@ stdenv.mkDerivation rec {
>      # the boot time is set to the epoch because the system has no RTC. We
>      # explicitly enable it for cases where it can't be detected automatically,
>      # such as when cross-compiling.
> -    ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes";
> +    ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes"
> +    # this function exists in libc but is not provided by any header, leading
> +    # to its detection at configure flag and failure at build time, I think
> +    ++ optional stdenv.hostPlatform.isFreeBSD "ac_cv_func_random_r=no";

Thank you so much for the wonderful investigation!
