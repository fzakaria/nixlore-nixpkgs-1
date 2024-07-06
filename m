From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:45:38 +0000
Message-ID: <307880.rc1667278927@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253464@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667278927
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    substituteInPlace src/ld/InputFiles.cpp \
> +      --subst-var-by libllvm '${lib.getLib llvm}'
> +    substituteInPlace src/ld/parsers/lto_file.cpp \
> +      --subst-var-by libllvm '${lib.getLib llvm}'
> +
> +    # Use portable includes
> +    substituteInPlace src/ld/code-sign-blobs/endian.h \
> +      --replace-fail '#include <machine/endian.h>' '#include <sys/types.h>'

The comments should be self-explanatory. It’s used on Darwin with an eye towards Linux (which is not complete because I wanted to get something done for Darwin because that’s what is actually important).
