From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Fri, 05 Jul 2024 19:40:25 +0000
Message-ID: <320432.c2211335142@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2211335142
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /nix/store/5wai507cjnqi8v510nxamhxwlp63i938-llvm-18.1.7-dev/bin/llvm-config --ldflags
-L/nix/store/bgfnx7dszvnxqnh858ahcnxwh4jwqjv7-llvm-18.1.7-lib/lib

$ lddtree /nix/store/bgfnx7dszvnxqnh858ahcnxwh4jwqjv7-llvm-18.1.7-lib/lib/libLLVM.so
/nix/store/bgfnx7dszvnxqnh858ahcnxwh4jwqjv7-llvm-18.1.7-lib/lib/libLLVM.so (interpreter => None)
    libffi.so.8 => /nix/store/zzasymskvwvj4x4x4xrni5g255ngq4lx-libffi-3.4.6/lib/libffi.so.8
    librt.so.1 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/librt.so.1
    libdl.so.2 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libdl.so.2
    libz.so.1 => /nix/store/2qxcwya8zizcdmiwhpd7wvdxad5x5ygw-zlib-1.3.1/lib/libz.so.1
    libncursesw.so.6 => /nix/store/924k307m9myphvm8aqc82nmj44iqsqgl-ncurses-6.4.20221231/lib/libncursesw.so.6
    libxml2.so.2 => /nix/store/w7yxq7ff9i21427j9r2wshkfa8gxlfvm-libxml2-2.12.7/lib/libxml2.so.2
    libstdc++.so.6 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libstdc++.so.6
    libm.so.6 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libm.so.6
    libgcc_s.so.1 => /nix/store/fhwb7ciggg1prl74bahcg36r5bhnkza1-gcc-13.3.0-lib/lib/libgcc_s.so.1
    libc.so.6 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/libc.so.6
    ld-linux-aarch64.so.1 => /nix/store/xkq5l64pzxp6kb2g6dphd17b8l55cjd4-glibc-2.39-52/lib/ld-linux-aarch64.so.1
```

Ah ha, we need to figure out how to enable producing LLVM with libc++ enabled instead of libstdc++.
