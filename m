From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: fix build for riscv64-linux
Date: Sun, 06 Jul 2025 11:23:50 +0000
Message-ID: <422903.rc2188196672@nixpkgs.nixlore.dev>
In-Reply-To: <422903.patch.4a3c1a1ab208@nixpkgs.nixlore.dev>
References: <422903@nixpkgs.nixlore.dev> <422903.patch.4a3c1a1ab208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422903#discussion_r2188196672
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
> @@ -69,10 +69,17 @@ stdenv.mkDerivation rec {
> [...]
> +      sed -i configure \
> +          -e 's/NOEXECSTACK_FLAGS=$/NOEXECSTACK_FLAGS="-Wa,--noexecstack"/'
> +    ''
> +    # The cipher/simd-common-riscv.h wasn't added to the release tarball, please remove this hack on next version update
> +    # https://dev.gnupg.org/T7647
> +    # https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgcrypt.git;a=blob_plain;f=cipher/simd-common-riscv.h;h=8381000f9ac148c60a6963a1d9ec14a3fee1c576;hb=81ce5321b1b79bde6dfdc3c164efb40c13cf656b
> +    + lib.optionalString stdenv.hostPlatform.isRiscV ''
> +      cp ${./simd-common-riscv.h} cipher/simd-common-riscv.h

I guess it's better to fetch the file with `fetchurl`?
