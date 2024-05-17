From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Fri, 17 May 2024 15:55:15 +0000
Message-ID: <311764.rc1605233075@nixpkgs.nixlore.dev>
In-Reply-To: <311764.rc1601201369@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.rc1601201369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1605233075
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -16,7 +16,7 @@
>  , minimal ? true
>  , withOpenssl ? !minimal, openssl
>  , withPrefix ? false
> -, singleBinary ? "symlinks" # you can also pass "shebangs" or false
> +, singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false

Best I can tell, coreutils is busted for the single-binary build, and freebsd just happens to trigger it. [This](https://github.com/coreutils/coreutils/blob/master/src/local.mk#L485) seems to be the root cause - mixing DEPENDENCIES (i.e. make target prerequisites) and LDADD (i.e. flags for ld) is a really bad idea, since suddenly you have -lintl as a make target.

I don't know why shebangs was working two days ago. Maybe suddenly stripping all our libs causes coreutils configure to detect different LDADD flags? For the record, it also fails with the same reason outside of nix.

I'm going to revert to singleBinary = false, submit an upstream issue, link to said upstream issue, and move on with my life.
