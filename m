From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] binutils: fix build on Darwin
Date: Thu, 04 Jul 2024 18:22:47 +0000
Message-ID: <324613.rc1665989052@nixpkgs.nixlore.dev>
In-Reply-To: <324613.rc1665963270@nixpkgs.nixlore.dev>
References: <324613@nixpkgs.nixlore.dev> <324613.rc1665963270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324613#discussion_r1665989052
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/0001-libtool.m4-update-macos-version-detection-block.patch b/pkgs/development/tools/misc/binutils/0001-libtool.m4-update-macos-version-detection-block.patch
> @@ -1,47 +1,24 @@
> -From 33a8dc728eb5da3e1d3439c96810d1f6b2660b89 Mon Sep 17 00:00:00 2001
> -From: Andrew Childs <andrew.childs@bibo.com.ph>
> -Date: Tue, 22 Feb 2022 12:24:46 +0900
> +From 368f26bfece3899a8c992cfec66427266918ab80 Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>

I don’t think this is the right fix for upstream. It doesn’t even try to address the versioning logic in `libtool.m4`. It’s a replacement for the previous patch, which I assume had stopped applying due to [079b20e](https://sourceware.org/git/?p=binutils-gdb.git;a=commitdiff;h=047b13da37d308778c91bfb744e8d695e56af77d;hp=079b20e89d3c511716bafb3369336e2b1c165bd5).

What’s the correct fix? I don’t know. Upstream could update the deployment target check, add a check for `darwin2*`, or even probe the linker to see which features it supports for weak linking. Homebrew doesn’t apply any patches, so it may be that our linker is too old, or there’s something weird about our environment.
