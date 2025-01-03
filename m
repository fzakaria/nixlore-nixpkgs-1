From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy{27,310}: 7.3.12 -> 7.3.17
Date: Fri, 03 Jan 2025 10:52:31 +0000
Message-ID: <370527.rc1901671724@nixpkgs.nixlore.dev>
In-Reply-To: <370527.rc1901665751@nixpkgs.nixlore.dev>
References: <370527@nixpkgs.nixlore.dev> <370527.rc1901665751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370527#discussion_r1901671724
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/8.5.nix b/pkgs/development/interpreters/tcl/8.5.nix
> @@ -12,5 +12,9 @@ callPackage ./generic.nix (
>        url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
>        sha256 = "066vlr9k5f44w9gl9382hlxnryq00d5p6c7w5vq1fgc7v9b49w6k";
>      };
> +
> +    extraPatch = ''
> +      substituteInPlace 'generic/tclInt.h' --replace-fail 'typedef int ptrdiff_t;' ""
> +    '';

Actually, this is a fix for tk-8_5. The fix is just done in the headers of tcl 8.5. I must reword the commit message.

Or maybe there is a better fix for tk 8.5
