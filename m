From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 08 Oct 2024 16:06:35 +0000
Message-ID: <344665.rc1792152945@nixpkgs.nixlore.dev>
In-Reply-To: <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1792152945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -41,7 +41,10 @@
>  sub runConfig {
>  
>      # Run `make config'.
> -    my $pid = open2(\*IN, \*OUT, "make -C $ENV{SRC} O=$buildRoot config SHELL=bash ARCH=$ENV{ARCH} CC=$ENV{CC} HOSTCC=$ENV{HOSTCC} HOSTCXX=$ENV{HOSTCXX} $makeFlags");
> +    #
> +    # We have to pass through the target toolchain, because `make config` checks them for versions. This is
> +    # required to get clang LTO working, among other things.
> +    my $pid = open2(\*IN, \*OUT, "make -C $ENV{SRC} O=$buildRoot config SHELL=bash ARCH=$ENV{ARCH} CC=$ENV{CC} HOSTCC=$ENV{HOSTCC} HOSTCXX=$ENV{HOSTCXX} LD=$ENV{LD} NM=$ENV{NM} AR=$ENV{AR} OBJCOPY=$ENV{OBJCOPY} $makeFlags");

We should probably split those into multiple lines at this point
