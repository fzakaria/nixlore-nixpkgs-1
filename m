From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 05:02:28 +0000
Message-ID: <320432.c2184535065@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184535065
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd /tmp/nix-build-rustc-aarch64-unknown-linux-gnu-1.78.0.drv-2/rustc-1.78.0-src/build/aarch64-unknown-linux-gnu/stage0-rustc/aarch64-unknown-linux-gnu/release/librustc_driver.so
	linux-vdso.so.1 (0x0000ffff902ad000)
	libstd-c050d4df7a3d7ebf.so => not found
	libLLVM.so.18.1 => /nix/store/aj3ssh2d4x0jnzks4xax60v398kkpwj6-llvm-18.1.7-lib/lib/libLLVM.so.18.1 (0x0000ffff84450000)
	libc++.so.1 => /nix/store/xp3gv9y8vafinrw54nnk3h3xdwmacgnx-libcxx-aarch64-unknown-linux-gnu-18.1.7/lib/libc++.so.1 (0x0000ffff84310000)
	libc++abi.so.1 => /nix/store/xp3gv9y8vafinrw54nnk3h3xdwmacgnx-libcxx-aarch64-unknown-linux-gnu-18.1.7/lib/libc++abi.so.1 (0x0000ffff84290000)
	libunwind.so.1 => /nix/store/88q4gpmp3h31n8nrnrrb0pb96ly754qp-libunwind-aarch64-unknown-linux-gnu-17.0.6/lib/libunwind.so.1 (0x0000ffff84250000)
	libm.so.6 => /nix/store/gs8r10zx8snkc9yq9v4m186mhz5f9jzb-glibc-aarch64-unknown-linux-gnu-2.39-52/lib/libm.so.6 (0x0000ffff841a0000)
	libc.so.6 => /nix/store/gs8r10zx8snkc9yq9v4m186mhz5f9jzb-glibc-aarch64-unknown-linux-gnu-2.39-52/lib/libc.so.6 (0x0000ffff83fe0000)
	/nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/ld-linux-aarch64.so.1 (0x0000ffff90270000)
	libffi.so.8 => /nix/store/zzasymskvwvj4x4x4xrni5g255ngq4lx-libffi-3.4.6/lib/libffi.so.8 (0x0000ffff83fa0000)
	librt.so.1 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/librt.so.1 (0x0000ffff83f70000)
	libdl.so.2 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libdl.so.2 (0x0000ffff83f40000)
	libz.so.1 => /nix/store/2qxcwya8zizcdmiwhpd7wvdxad5x5ygw-zlib-1.3.1/lib/libz.so.1 (0x0000ffff83f00000)
	libncursesw.so.6 => /nix/store/924k307m9myphvm8aqc82nmj44iqsqgl-ncurses-6.4.20221231/lib/libncursesw.so.6 (0x0000ffff83e70000)
	libxml2.so.2 => /nix/store/w7yxq7ff9i21427j9r2wshkfa8gxlfvm-libxml2-2.12.7/lib/libxml2.so.2 (0x0000ffff83d00000)
	libstdc++.so.6 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x0000ffff83aa0000)
	libgcc_s.so.1 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x0000ffff83a60000)
	libpthread.so.0 => /nix/store/gs8r10zx8snkc9yq9v4m186mhz5f9jzb-glibc-aarch64-unknown-linux-gnu-2.39-52/lib/libpthread.so.0 (0x0000ffff83a30000)
```
