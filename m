From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 13:45:41 +0000
Message-ID: <369323.rc1899554901@nixpkgs.nixlore.dev>
In-Reply-To: <369323.rc1899537817@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.rc1899537817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899554901
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/gcc14.patch b/pkgs/by-name/cg/cgdb/gcc14.patch
> @@ -0,0 +1,13 @@
> +diff --git a/configure b/configure

https://salsa.debian.org/sramacher/cgdb/-/raw/master/debian/patches/0001-Fix-handling-of-local-m4-macros.patch does it.

and https://salsa.debian.org/sramacher/cgdb/-/blob/master/debian/patches/0002-configure-Avoid-implicit-int-in-readline-check.patch?ref_type=heads fixes the implicit int for readline.

so can fetch those patches and use autoreconfHook and should be good.

patches should use a commit rather than branch eg:
https://salsa.debian.org/sramacher/cgdb/-/raw/fdcfab0d5e91db3488b1568554856d8174278fc6/debian/patches/0001-Fix-handling-of-local-m4-macros.patch
