From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Thu, 16 May 2024 09:32:04 +0000
Message-ID: <311764.rc1602988150@nixpkgs.nixlore.dev>
In-Reply-To: <311764.rc1602789578@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.rc1602789578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1602988150
X-GitHub-Login: rhelmot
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

No, on non-Nix builds this value is detected automatically. I'm really not sure what could cause this
