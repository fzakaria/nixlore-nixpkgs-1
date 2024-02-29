From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Thu, 29 Feb 2024 05:56:46 +0000
Message-ID: <292043.rc1507051179@nixpkgs.nixlore.dev>
In-Reply-To: <292043.rc1505853794@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.rc1505853794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1507051179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -1,75 +1,112 @@
> [...]
> -# https://reviews.llvm.org/rG1687f2bbe2e2aaa092f942d4a97d41fad43eedfb
> -, headersOnly ? false
>  }:
>  
>  let
>    basename = "libcxx";
> -in
> +  cxxabi = if stdenv.hostPlatform.isFreeBSD then libcxxrt else null;

thanks for the comment! so i don't think that external cxxabi is really supported. it isn't with darwin and on linux `libc++.so` is a linker script `INPUT(libc++.so.1 -lc++abi)` which has unexpected results unless the path to libcxxabi is already in the rpath -- which it ends up being when libcxx and libcxxabi are in the same directory.

eg, using main
```console
# nix-shell  --expr 'with import ./. {}; pkgsLLVM.mkShell {}' --pure
$ cat > main.cxx
#include <iostream>
int main(void)
{
        std::cout << "hi" << std::endl;
        return 0;
}
$ $CXX main.cxx -c -o main.o
$ $CC main.o main -lc++
$ ldd main
        linux-vdso.so.1 (0x00007ffdc9de9000)
        libc++.so.1 => /nix/store/6cklw61jn8r9rzdcr6lqnrz42smlx9l1-libcxx-x86_64-unknown-linux-gnu-16.0.6/lib/libc++.so.1 (0x00007fd790127000)
        libc++abi.so.1 => not found
        libunwind.so.1 => /nix/store/7hnp0hx6j0ddi24wlr6b76s3l9rqshbq-libunwind-x86_64-unknown-linux-gnu-16.0.6/lib/libunwind.so.1 (0x00007fd790117000)
        libc.so.6 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libc.so.6 (0x00007fd78ff2f000)
        libpthread.so.0 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libpthread.so.0 (0x00007fd78ff28000)
        libm.so.6 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libm.so.6 (0x00007fd78fe46000)
        librt.so.1 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/librt.so.1 (0x00007fd78fe41000)
        libc++abi.so.1 => /nix/store/4gkiw4yig34hv2vdrxaqrahx6w9vsqk8-libcxxabi-x86_64-unknown-linux-gnu-16.0.6/lib/libc++abi.so.1 (0x00007fd78fdfe000)
        libdl.so.2 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libdl.so.2 (0x00007fd78fdf9000)
        /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/ld-linux-x86-64.so.2 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007fd790232000)
```
and after the change in this PR
```console
# nix-shell --expr 'with import ./. {}; pkgsLLVM.mkShell {}' --pure
$ cat > main.cxx
#include <iostream>
int main(void)
{
        std::cout << "hi" << std::endl;
        return 0;
}
$ $CXX main.cxx -c -o main.o
$ $CC main.o main -lc++
$ ldd main
        linux-vdso.so.1 (0x00007ffc8a87e000)
        libc++.so.1 => /nix/store/qls1laczvb984q9b57cg7k4sxrj15az1-libcxx-x86_64-unknown-linux-gnu-16.0.6/lib/libc++.so.1 (0x00007fbc8ec98000)
        libc++abi.so.1 => /nix/store/qls1laczvb984q9b57cg7k4sxrj15az1-libcxx-x86_64-unknown-linux-gnu-16.0.6/lib/libc++abi.so.1 (0x00007fbc8ec55000)
        libunwind.so.1 => /nix/store/7hnp0hx6j0ddi24wlr6b76s3l9rqshbq-libunwind-x86_64-unknown-linux-gnu-16.0.6/lib/libunwind.so.1 (0x00007fbc8ec45000)
        libc.so.6 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libc.so.6 (0x00007fbc8ea5d000)
        libpthread.so.0 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libpthread.so.0 (0x00007fbc8ea56000)
        libm.so.6 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libm.so.6 (0x00007fbc8e974000)
        librt.so.1 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/librt.so.1 (0x00007fbc8e96f000)
        libdl.so.2 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/libdl.so.2 (0x00007fbc8e96a000)
        /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib/ld-linux-x86-64.so.2 => /nix/store/kgvdihk6h8baj8dh3qnx9mzqzkrnlrnf-glibc-x86_64-unknown-linux-gnu-2.38-44/lib64/ld-linux-x86-64.so.2 (0x00007fbc8eda3000)
```
freebsd still has issues given it is using an external libcxxrt but in PR https://github.com/NixOS/nixpkgs/pull/254801 (revive freebsd stdenv) it looks like they are using libcxxabi so will be fine using the bundled libcxxabi in this PR

i tried to test freebsd on master but get build failures when trying
```console
$ nix-build -A pkgsCross.x86_64-freebsd.hello
CMake Error at /build/libcxx-src-16.0.6/libcxx/cmake/Modules/HandleLibCXXABI.cmake:59 (add_library):
  No SOURCES given to target: libcxx-abi-headers-generate-private-headers
Call Stack (most recent call first):
  /build/libcxx-src-16.0.6/libcxx/cmake/Modules/HandleLibCXXABI.cmake:155 (import_private_headers)
  /build/libcxx-src-16.0.6/libcxx/CMakeLists.txt:491 (include)
```
