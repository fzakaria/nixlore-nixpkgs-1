From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix compiling with clang
Date: Tue, 15 Oct 2024 18:37:52 +0000
Message-ID: <348676.rc1801725802@nixpkgs.nixlore.dev>
In-Reply-To: <348676.rc1801717354@nixpkgs.nixlore.dev>
References: <348676@nixpkgs.nixlore.dev> <348676.rc1801717354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348676#discussion_r1801725802
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
>    '' + lib.optionalString stdenv.hostPlatform.isMinGW ''
>      sed -i "s/@GNULIB_CLOSE@/1/" */*/unistd.in.h
> +  ''
> +    # PR: https://github.com/NixOS/nixpkgs/issues/348658

I spent like 15 minutes looking into it and got completely stumped, this is the best solution I was able to find lol. The macros for things like having the config, libc, and getcwd exists so theoretically it should just work.
