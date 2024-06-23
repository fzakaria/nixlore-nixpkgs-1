From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 06:56:02 +0000
Message-ID: <320432.c2184713592@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184713592
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's coming from libLLVM-18.so

```
$ lddtree rustc-1.78.0-src/build/x86_64-unknown-linux-gnu/stage0-rustc/x86_64-unknown-linux-gnu/release/deps/librustc_driver-efe5ce4551543726.so
rustc-1.78.0-src/build/x86_64-unknown-linux-gnu/stage0-rustc/x86_64-unknown-linux-gnu/release/deps/librustc_driver-efe5ce4551543726.so (interpreter => None)
    libstd-340c333d259286f6.so => None
    libLLVM.so.18.1 => /nix/store/s2g9xqj2vksa860fblfrvjwfq9l8s9hf-llvm-18.1.7-lib/lib/libLLVM.so.18.1
        libffi.so.8 => /nix/store/nj9g42fdsm8l2z43kfcahch3px2q209a-libffi-3.4.6/lib/libffi.so.8
        librt.so.1 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/librt.so.1
        libdl.so.2 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libdl.so.2
        libz.so.1 => /nix/store/971g0fka30djkcww2ddpx7q66dr86c1q-zlib-1.3.1/lib/libz.so.1
        libncursesw.so.6 => /nix/store/qi2525fzsnmgayxba5gxc2xi3x80g99x-ncurses-6.4.20221231/lib/libncursesw.so.6
        libxml2.so.2 => /nix/store/ijawh3br4cpcgjpgqx8ih2n39vrh1gb0-libxml2-2.12.7/lib/libxml2.so.2
        libstdc++.so.6 => /nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib/lib/libstdc++.so.6
        libgcc_s.so.1 => /nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib/lib/libgcc_s.so.1
    libc++.so.1 => /nix/store/nygqni9p5qnfvc4a5pcay4x5ipfldv2b-libcxx-x86_64-unknown-linux-gnu-18.1.7/lib/libc++.so.1
        libpthread.so.0 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libpthread.so.0
    libc++abi.so.1 => /nix/store/nygqni9p5qnfvc4a5pcay4x5ipfldv2b-libcxx-x86_64-unknown-linux-gnu-18.1.7/lib/libc++abi.so.1
    libunwind.so.1 => /nix/store/jgcsjmibazb4j1h9mnl2s1llw1s8k7rr-libunwind-x86_64-unknown-linux-gnu-18.1.7/lib/libunwind.so.1
    libm.so.6 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libm.so.6
    libc.so.6 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libc.so.6
    ld-linux-x86-64.so.2 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/ld-linux-x86-64.so.2
```

tho if i build `pkgsLLVM.llvmPackages_18.llvm.lib` i get a different `llvm` that links to libc++
```
$ ldd result-lib/lib/libLLVM-18.so
        linux-vdso.so.1 (0x00007ffe823f0000)
        libffi.so.8 => /nix/store/8n7xnqf58r346gyqkdndf77bzdwvyyiw-libffi-x86_64-unknown-linux-gnu-3.4.6/lib/libffi.so.8 (0x00007765ce7f0000)
        librt.so.1 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/librt.so.1 (0x00007765ce7eb000)
        libdl.so.2 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libdl.so.2 (0x00007765ce7e6000)
        libm.so.6 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libm.so.6 (0x00007765ce701000)
        libz.so.1 => /nix/store/y981j2h4l434pwlxkndb0hyr8d4nzj8p-zlib-x86_64-unknown-linux-gnu-1.3.1/lib/libz.so.1 (0x00007765ce6e5000)
        libncursesw.so.6 => /nix/store/dfjn7pp647yynz00q9sh99m14k117my2-ncurses-x86_64-unknown-linux-gnu-6.4.20221231/lib/libncursesw.so.6 (0x00007765ce676000)
        libxml2.so.2 => /nix/store/1li7wm6jnaq605wff8ndam4jdk1yxphw-libxml2-x86_64-unknown-linux-gnu-2.12.7/lib/libxml2.so.2 (0x00007765ce50a000)
        libunwind.so.1 => /nix/store/qx2dlha9v7ygz86hqgcab6k0lklkg6c4-libunwind-x86_64-unknown-linux-gnu-17.0.6/lib/libunwind.so.1 (0x00007765ce4fa000)
        libc++.so.1 => /nix/store/5lpz44g5bdp14acxgklwm1bwq20m959a-libcxx-x86_64-unknown-linux-gnu-17.0.6/lib/libc++.so.1 (0x00007765ce3f2000)
        libc++abi.so.1 => /nix/store/5lpz44g5bdp14acxgklwm1bwq20m959a-libcxx-x86_64-unknown-linux-gnu-17.0.6/lib/libc++abi.so.1 (0x00007765ce3af000)
        libc.so.6 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libc.so.6 (0x00007765ce1c3000)
        /lib64/ld-linux-x86-64.so.2 (0x00007765d618c000)
        libpthread.so.0 => /nix/store/rm55mpazwjb8315dr36gdhb3zyjci7vy-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/libpthread.so.0 (0x00007765ce1be000)
```
