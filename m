From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:48:53 +0000
Message-ID: <307880.rc1667283298@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253464@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667283298
X-GitHub-Login: paparodeo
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

i feel like i am missing the core concept of why this needs to work on linux.
