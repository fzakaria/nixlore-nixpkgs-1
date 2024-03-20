From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 02:57:31 +0000
Message-ID: <296284.rc1531461812@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531461812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

that doesn't seem like a result of removing the patch. looking at llvm17 it has the same issue.
```
result/lib/libomptarget.so.17:
        linux-vdso.so.1 (0x00007ffd5ade4000)
        libomp.so => /home/anna/src/nix.4/result/lib/libomp.so (0x00007c5e54dc9000)
        libLLVM-17.so => /nix/store/a57hwpz8g9m990sbmlc6ms9v3sjhpn3k-llvm-17.0.6-lib/lib/libLLVM-17.so (0x00007c5e4c200000)
        libdl.so.2 => /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/libdl.so.2 (0x00007c5e54dc4000)
        libstdc++.so.6 => /nix/store/agp6lqznayysqvqkx4k1ggr8n1rsyi8c-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x00007c5e4be00000)
        libm.so.6 => /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/libm.so.6 (0x00007c5e54ce0000)
        libgcc_s.so.1 => /nix/store/agp6lqznayysqvqkx4k1ggr8n1rsyi8c-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007c5e54cbb000)
        libc.so.6 => /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/libc.so.6 (0x00007c5e4bc17000)
        /lib64/ld-linux-x86-64.so.2 (0x00007c5e54f0f000)
        libffi.so.8 => /nix/store/wb7d5iw5f08qbm6p72pz1mdd4qgcb7gs-libffi-3.4.6/lib/libffi.so.8 (0x00007c5e54caa000)
        librt.so.1 => /nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/librt.so.1 (0x00007c5e54ca3000)
        libz.so.1 => /nix/store/zbaajn0dk65kwvrcglhli1j4xx4vhvvj-zlib-1.3.1/lib/libz.so.1 (0x00007c5e54c85000)
        libncursesw.so.6 => /nix/store/1n8dg5f4435qm73m4b9m0479igx7iq7l-ncurses-6.4/lib/libncursesw.so.6 (0x00007c5e54c11000)
        libxml2.so.2 => /nix/store/6wfv81r4danww91b2p3i7i46l7n1lcs1-libxml2-2.12.5/lib/libxml2.so.2 (0x00007c5e4c0a0000)
``
