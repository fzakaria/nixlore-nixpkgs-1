From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Fri, 17 May 2024 01:19:21 +0000
Message-ID: <311764.rc1604229554@nixpkgs.nixlore.dev>
In-Reply-To: <311764.rc1602789578@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.rc1602789578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1604229554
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

Without a doubt, chasing this rabbit hole was the most awful experience I've had debugging freebsd/nix so far. Our libc had a bunch of local symbols in it, which are usually removed by stripping. These are what was being picked up by coreutils configure to believe that random_r existed. The reason they weren't being stripped was that *our install wrapper purposefully discarded the flag that would cause it to invoke strip*. The nixpkgs blame goes back to the original init freebsd commit. I can't for the life of me figure out why this would be considering that the same commit specifies that that flag should be passed! I suppose it has fallen to me to debug this weighty error. Everyone say, "Thank you, Atlas". Fix pushed.
