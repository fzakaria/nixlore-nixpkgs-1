From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking issue with clang++
Date: Mon, 06 Jan 2025 22:07:15 +0000
Message-ID: <371540.c2574011325@nixpkgs.nixlore.dev>
In-Reply-To: <371540@nixpkgs.nixlore.dev>
References: <371540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371540#issuecomment-2574011325
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with `-fno-builtin` "fixes" this problem. It's a bit of a hack, but hopefully this should help whoever is debugging this.

Using `-fno-builtin-memset -fno-builtin-memcpy` narrows this down further.

Using `export NIX_DEBUG=1` shows that is it using `-rpath /nix/store/b2b50p9f3anlr0ysfnksrgbbdx8lx6mx-libcxx-19.1.5/lib`

Performing `grep -R memset` within that dir shows that memset is part of libc++. However, there is no `*.inline`. 

I've found the the actual strings within the files:

``` sh
/nix/store/nh3l4gz5li46lk0cn2if9rb9ks2ly16d-llvm-19.1.5-lib/lib
❯ grep -R memset.inline
grep: libLLVM-19.so: binary file matches
grep: libLLVM.so: binary file matches
grep: libLLVM.so.19.1: binary file matches
grep: libLLVMCore.a: binary file matches
```

This also shows up in within the `ld` command via `-L`
```
-L/nix/store/mgdrglr25yp24y82z4kcfbm9lszsx6q5-llvm-19.1.5-lib/lib
-L/nix/store/nh3l4gz5li46lk0cn2if9rb9ks2ly16d-llvm-19.1.5-lib/lib
```

Tracing these files leads me to find that within `libLLVM.so`:
``` sh
nm /nix/store/mgdrglr25yp24y82z4kcfbm9lszsx6q5-llvm-19.1.5-lib/lib/libLLVM.so.19.1

...

0000000005de2f60 t max_is_manifestly_unbounded
                 U memchr@GLIBC_2.2.5
                 U memcmp@GLIBC_2.2.5
                 U memcpy@GLIBC_2.14
                 U memmove@GLIBC_2.2.5
                 U memset@GLIBC_2.2.5

...
```

As per: https://llvm.org/docs/CommandGuide/llvm-nm.html
```
U
    Named object is undefined in this file.
```

Meaning this reference to GLIBC_2.2.5 is not found in this fine. I've traced libc to

``` sh
nm /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6
```

This does contain `memset` but not `*.inline`.

I'll update this more as I find out more.
