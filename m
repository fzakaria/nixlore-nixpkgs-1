From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix CVE-2025-5278
Date: Fri, 30 May 2025 08:09:04 +0000
Message-ID: <412276.rc2115369790@nixpkgs.nixlore.dev>
In-Reply-To: <412276.patch.59918e44cf78@nixpkgs.nixlore.dev>
References: <412276@nixpkgs.nixlore.dev> <412276.patch.59918e44cf78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412276#discussion_r2115369790
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -124,6 +132,8 @@ stdenv.mkDerivation rec {
>      [
>        perl
>        xz.bin
> +      autoconf
> +      automake

I tried moving autoreconfHook here, but that didn't work. The patch touches one of the tests .mk files.

Dies with:

```
m4/yield.m4:9: gl_YIELD is expanded from...
m4/gnulib-comp.m4:1139: gl_INIT is expanded from...
configure.ac:63: the top level
configure:9985: error: possibly undefined macro: gl_ANYTHREADLIB_EARLY
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure:23465: error: possibly undefined macro: gl_PTHREADLIB
configure:23578: error: possibly undefined macro: gl_WEAK_SYMBOLS
configure:26833: error: possibly undefined macro: gl_TYPE_WINT_T_PREREQ
```
