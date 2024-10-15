From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix compiling with clang
Date: Tue, 15 Oct 2024 19:41:31 +0000
Message-ID: <348676.rc1801814658@nixpkgs.nixlore.dev>
In-Reply-To: <348676.rc1801717354@nixpkgs.nixlore.dev>
References: <348676@nixpkgs.nixlore.dev> <348676.rc1801717354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348676#discussion_r1801814658
X-GitHub-Login: Artturin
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

```suggestion
    # ISSUE: https://github.com/NixOS/nixpkgs/issues/348658
```

It's probably either a clang issue or a glibc issue?
