From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib60870: update mbedtls
Date: Wed, 16 Jul 2025 08:17:13 +0000
Message-ID: <425512.c3077495839@nixpkgs.nixlore.dev>
In-Reply-To: <425512@nixpkgs.nixlore.dev>
References: <425512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425512#issuecomment-3077495839
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds locally on `aarch64-linux` and `aarch64-darwin`.

It also properly links against mbedtls v3.6:

Linux
```shell
$ ldd /nix/store/12lwxgpsyhr6vp0snc2709vlmf38gnjh-lib60870-2.3.6/lib/liblib60870.so
	linux-vdso.so.1 (0x0000ffffa5eb4000)
	libmbedcrypto.so.16 => /nix/store/jnwm3ik73lq0mb46xnii9gicq7w0lcz0-mbedtls-3.6.3/lib/libmbedcrypto.so.16 (0x0000ffffa5d50000)
	libmbedx509.so.7 => /nix/store/jnwm3ik73lq0mb46xnii9gicq7w0lcz0-mbedtls-3.6.3/lib/libmbedx509.so.7 (0x0000ffffa5d10000)
	libmbedtls.so.21 => /nix/store/jnwm3ik73lq0mb46xnii9gicq7w0lcz0-mbedtls-3.6.3/lib/libmbedtls.so.21 (0x0000ffffa5ca0000)
	libc.so.6 => /nix/store/64fznx6zkh92i6yf144f06il9lh2rxyw-glibc-2.40-66/lib/libc.so.6 (0x0000ffffa5ac0000)
	/nix/store/myf5swnbwk96kzs654k75s9fnfxhyaiz-glibc-2.40-36/lib/ld-linux-aarch64.so.1 (0x0000ffffa5e77000)
```

MacOS
```shell
otool -L /nix/store/w250p5rax9lc7q17dk0j2nmvaiwhfzx7-lib60870-2.3.6/lib/liblib60870.2.3.5.dylib
/nix/store/w250p5rax9lc7q17dk0j2nmvaiwhfzx7-lib60870-2.3.6/lib/liblib60870.2.3.5.dylib:
	/nix/store/w250p5rax9lc7q17dk0j2nmvaiwhfzx7-lib60870-2.3.6/lib/liblib60870.2.3.5.dylib (compatibility version 2.3.5, current version 0.0.0)
	/nix/store/jhywc9xp55vag3p56jg33z0hj1kwlakc-mbedtls-3.6.3/lib/libmbedcrypto.16.dylib (compatibility version 16.0.0, current version 3.6.3)
	/nix/store/jhywc9xp55vag3p56jg33z0hj1kwlakc-mbedtls-3.6.3/lib/libmbedx509.7.dylib (compatibility version 7.0.0, current version 3.6.3)
	/nix/store/jhywc9xp55vag3p56jg33z0hj1kwlakc-mbedtls-3.6.3/lib/libmbedtls.21.dylib (compatibility version 21.0.0, current version 3.6.3)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```

On an unrelated note:

It seems our library file is prefixed superfluously with `lib`:

```shell
at 10:14:13 zsh ❯ ll /nix/store/12lwxgpsyhr6vp0snc2709vlmf38gnjh-lib60870-2.3.6/lib
total 844
-r--r--r-- 1 root root 464024 Jan  1  1970 liblib60870.a
lrwxrwxrwx 1 root root     20 Jan  1  1970 liblib60870.so -> liblib60870.so.2.3.5
-r-xr-xr-x 1 root root 394768 Jan  1  1970 liblib60870.so.2.3.5
```
