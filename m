From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhsenv-bubblewrap includes /usr/lib and /usr/lib32 in LD_LIBRARY_PATH
Date: Thu, 26 Oct 2023 11:46:07 +0000
Message-ID: <262775.c1780954194@nixpkgs.nixlore.dev>
In-Reply-To: <262775@nixpkgs.nixlore.dev>
References: <262775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262775#issuecomment-1780954194
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it seems that without `LD_LIBRARY_PATH` ld.so is unable to find libraries.

I have a precompiled clang, and ldd shows:
```console
> ldd clang
        linux-vdso.so.1 (0x00007ffff7fc8000)
        libpthread.so.0 => /lib/libpthread.so.0 (0x00007ffff7fbd000)
        librt.so.1 => /lib/librt.so.1 (0x00007ffff7fb8000)
        libdl.so.2 => /lib/libdl.so.2 (0x00007ffff7fb3000)
        libz.so.1 => /lib/libz.so.1 (0x00007ffff7f94000)
        libtinfo.so.5 => /lib/libtinfo.so.5 (0x00007ffff7f2c000)
        libm.so.6 => /lib/libm.so.6 (0x00007ffff7e4a000)
        libgcc_s.so.1 => /lib/libgcc_s.so.1 (0x00007ffff7e29000)
        libc.so.6 => /lib/libc.so.6 (0x00007ffff7c42000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/pq23w2wmy4kzndyv06c1a6k0mkpqhff4-glibc-multi-2.37-45/lib/ld-linux-x86-64.so.2 (0x00007ffff7fca000)
```
```console
> LD_LIBRARY_PATH= ldd clang
        linux-vdso.so.1 (0x00007ffff7fc8000)
        libpthread.so.0 => /lib/libpthread.so.0 (0x00007ffff7fba000)
        librt.so.1 => /lib/librt.so.1 (0x00007ffff7fb5000)
        libdl.so.2 => /lib/libdl.so.2 (0x00007ffff7fb0000)
        libz.so.1 => /lib/libz.so.1 (0x00007ffff7f91000)
        libtinfo.so.5 => not found
        libm.so.6 => /lib/libm.so.6 (0x00007ffff7eaf000)
        libgcc_s.so.1 => /lib/libgcc_s.so.1 (0x00007ffff7e8e000)
        libc.so.6 => /lib/libc.so.6 (0x00007ffff7ca7000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/pq23w2wmy4kzndyv06c1a6k0mkpqhff4-glibc-multi-2.37-45/lib/ld-linux-x86-64.so.2 (0x00007ffff7fca000)
```
It seems that /lib is not searched because ld.so is installed prefixed.
```console
> ld.so --help
<snip>
Shared library search path:
  (libraries located via /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/etc/ld.so.cache)
  /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/lib (system search path)
  /nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib (system search path)
<snip>
```
and the prefixed path only have the basics.

However I am still trying to understand why ld.so.cache is not used at all, since it's correctly symlinked:
```console
> ll /nix/store/whypqfa83z4bsn43n4byvmw80n4mg3r8-glibc-2.37-45/etc
total 5
lrwxrwxrwx 1 gary   users     16 Oct 26 12:29 ld.so.cache -> /etc/ld.so.cache
lrwxrwxrwx 1 gary   users     15 Oct 26 12:29 ld.so.conf -> /etc/ld.so.conf
-r--r--r-- 1 nobody nogroup 1634 Jan  1  1970 rpc
```
