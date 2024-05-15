From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Wed, 15 May 2024 00:46:20 +0000
Message-ID: <311777.rc1600814725@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600808159@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600808159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1600814725
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
> @@ -0,0 +1,21 @@
> +--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800

Yes... they do need to be specified. It seems they haven't been, which means they're not strictly required for the native FreeBSD stdenv, but will be required for other packages at some point. I'll fix this...
