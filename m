From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 16:51:59 +0000
Message-ID: <324489.c2211162800@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211162800
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW  just tried the named package on nixos-unstable @ 9f4128e00b0ae8ec65918efeba59db998750ead6 x86_64-linux as of now and I don't see a libstdc++ reference?

```
$ time nix build .#pkgsLLVM.llvmPackages.llvm  


$ ldd result/bin/llc
	linux-vdso.so.1 (0x00007fb63b132000)
	libLLVM-17.so => /nix/store/23iz2aq1pg2hblfqwfgwjv676373hl2m-llvm-x86_64-unknown-linux-gnu-17.0.6-lib/lib/libLLVM-17.so (0x00007fb633600000)
	libunwind.so.1 => /nix/store/yxfrbxz86v4ksscxvj1sm91yfrkjm10v-libunwind-x86_64-unknown-linux-gnu-17.0.6/lib/libunwind.so.1 (0x00007fb63b0f8000)
	libc++.so.1 => /nix/store/bgg5gyykximml0045xpa69x60fj8bdyk-libcxx-x86_64-unknown-linux-gnu-17.0.6/lib/libc++.so.1 (0x00007fb63aff2000)
	libc++abi.so.1 => /nix/store/bgg5gyykximml0045xpa69x60fj8bdyk-libcxx-x86_64-unknown-linux-gnu-17.0.6/lib/libc++abi.so.1 (0x00007fb63afaf000)
	libm.so.6 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libm.so.6 (0x00007fb63351d000)
	libc.so.6 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libc.so.6 (0x00007fb633331000)
	libffi.so.8 => /nix/store/79v384kr3f9q9rp4b7zqbk1i3ny8bd9p-libffi-x86_64-unknown-linux-gnu-3.4.6/lib/libffi.so.8 (0x00007fb633321000)
	librt.so.1 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/librt.so.1 (0x00007fb63331a000)
	libdl.so.2 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libdl.so.2 (0x00007fb633315000)
	libz.so.1 => /nix/store/f5ackn4bl9arkv65p5x3yjiqcih7kbyy-zlib-x86_64-unknown-linux-gnu-1.3.1/lib/libz.so.1 (0x00007fb6332f9000)
	libncursesw.so.6 => /nix/store/4qggx4zhn0czcybk9d34i44vs0gn3han-ncurses-x86_64-unknown-linux-gnu-6.4.20221231/lib/libncursesw.so.6 (0x00007fb63328a000)
	libxml2.so.2 => /nix/store/jmxh31s69w2kbvfsqcacy4vb291dfkkj-libxml2-x86_64-unknown-linux-gnu-2.12.7/lib/libxml2.so.2 (0x00007fb63311e000)
	/nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/ld-linux-x86-64.so.2 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007fb63b134000)
	libpthread.so.0 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libpthread.so.0 (0x00007fb633117000)
```
