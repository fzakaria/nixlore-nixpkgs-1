From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:24:37 +0000
Message-ID: <307880.rc1667314499@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253464@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667314499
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

It’s not clear to me how vendoring a few headers increases the complexity of review, but the 10.12 SDK xnu headers are too old.
