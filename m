From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeatmydata: patch out LFS64 usage
Date: Sun, 12 May 2024 17:17:05 +0000
Message-ID: <292654.c2106318845@nixpkgs.nixlore.dev>
In-Reply-To: <292654@nixpkgs.nixlore.dev>
References: <292654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292654#issuecomment-2106318845
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change broke i686/armv7l build. Reverting the https://github.com/NixOS/nixpkgs/pull/292654/commits/c7f51f0032641a3fae293336070f42dd91b288d8 fixes the issue.
```
% nix-build . --no-out-link --fallback -A pkgs.libeatmydata --system i686-linux
this derivation will be built:
  /nix/store/i5gsj90x6ifvv6r2vhbls1vcm532ng5n-libeatmydata-131.drv
building '/nix/store/i5gsj90x6ifvv6r2vhbls1vcm532ng5n-libeatmydata-131.drv'..
<...............................................................................>
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/sg7y7dimdfyqizfmbyv8vclypmcv05dm-bash-5.2p26/bin/bash
make  all-am
make[1]: Entering directory '/build/source'
/nix/store/ycr4lskqlsrjnw0b439vic4wrm7k88xm-gnused-4.9/bin/sed -e 's!@''libdir''@!/nix/store/l6c7n0bl4jjkm9a2py6sj96gcqnjxslf-libeatmydata-131/lib!g' -e 's!@''libexecdir''@!/nix/store/l6c7n0bl4jjkm9a2py6sj96gcqnjxslf-libeatmydata-131/libexec!g' ./eatmydata.in > eatmydata
/nix/store/ycr4lskqlsrjnw0b439vic4wrm7k88xm-gnused-4.9/bin/sed -e 's!@''libdir''@!/nix/store/l6c7n0bl4jjkm9a2py6sj96gcqnjxslf-libeatmydata-131/lib!g' -e 's!@''libexecdir''@!/nix/store/l6c7n0bl4jjkm9a2py6sj96gcqnjxslf-libeatmydata-131/libexec!g' ./eatmydata.sh.in > eatmydata.sh
chmod +x eatmydata
  CC       libeatmydata/la-libeatmydata.lo
libeatmydata/libeatmydata.c:267:22: error: conflicting types for 'sync_file_range'; have 'int(int,  off_t,  off_t,  unsigned int)' {aka 'int(int,  long int,  long int,  unsigned int)'}
  267 | int LIBEATMYDATA_API sync_file_range(int fd, off_t offset, off_t nbytes,
      |                      ^~~~~~~~~~~~~~~
In file included from /nix/store/rz9shsz888nqmalm15hr9hhrgvdxbfh3-glibc-2.39-31-dev/include/bits/fcntl.h:61,
                 from /nix/store/rz9shsz888nqmalm15hr9hhrgvdxbfh3-glibc-2.39-31-dev/include/fcntl.h:35,
                 from libeatmydata/libeatmydata.c:26:
/nix/store/rz9shsz888nqmalm15hr9hhrgvdxbfh3-glibc-2.39-31-dev/include/bits/fcntl-linux.h:395:12: note: previous declaration of 'sync_file_range' with type 'int(int,  __off64_t,  __off64_t,  unsigned int)' {aka 'int(int,  long long int,  long long int,  unsigned int)'}
  395 | extern int sync_file_range (int __fd, __off64_t __offset, __off64_t __count,
      |            ^~~~~~~~~~~~~~~
make[1]: *** [Makefile:1050: libeatmydata/la-libeatmydata.lo] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:685: all] Error 2
```
