From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Mon, 19 May 2025 09:37:40 +0000
Message-ID: <408433.c2890342924@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-2890342924
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> understand the problem

ok i will try to explain with more details. so the kernel derivation just pulls in the compiler from stdenv, which is a wrapped compiler. with gcc, it works. but in general, since wrapper insert all kinds of flags thing can go wrong. and it does go wrong if you try to build kernel with clang.

see: https://github.com/ClangBuiltLinux/linux/issues/2041 https://github.com/ClangBuiltLinux/linux/issues/1983

two main issues:

- the wrapper adds `-fwrapv`, which is equivalent to clang's `-fno-strict-overflow` - added by the kernel makefile. since both are present, clang complains about the latter being unused, which fails because `-Werror`.
- same as above for `-nostdlibinc`.
- the wrapper adds `-Wl,--dynamic-linker=...`, which puts an INTERP program header into the ELF. kernel's tooling just can't handle this, and you get either crashes during build or an unbootable kernel.

and also other minor issues, like the wrapper constantly complaining:

```
Warning: supplying the --target ____ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```

so i did just that, use the unwrapped clang instead. since the unwrapped compiler cannot build normal programs - it cannot find standard headers or libraries, you need both wrapped and unwrapped clang to build the kernel. wrapped version for building tools that runs on the host during build, and unwrapped version for building the kernel. this is done by specifying `CC=..` (unwrapped, for kernel) and `HOSTCC=..` (wrapped, for tools) in `makeFlags`.

and the kernel builds  perfectly fine with this, but downstream packages don't. because they would pick up the wrong compiler from `kernelModuleMakeFlags`. zfs is one of them, another example is `nvidia-persistenced`, which uses `CC` to build user space programs.

like the kernel, zfs has user space parts and kernel parts, and does accept different compiler for each. the problem is just the variable names are different. equivalent of `HOSTCC` (kernel) is just `CC` (zfs), and `CC` -> `KERNEL_CC`. so to make sure zfs is built with the exactly same compilers as the kernel, you need to translate `kernelModuleMakeFlags` for zfs.
