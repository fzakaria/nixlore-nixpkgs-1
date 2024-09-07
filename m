From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sat, 07 Sep 2024 18:24:30 +0000
Message-ID: <331598.rc1748898876@nixpkgs.nixlore.dev>
In-Reply-To: <331598.rc1748823954@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.rc1748823954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1748898876
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "apply-patches"
> +    "module"
> +  ];
> +
> +  makeFlags =
> +    kernel.makeFlags
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}";

```
error: builder for '/nix/store/ymg3ja2y99bnzvcy7m08c741anm25zpf-amneziawg-1.0.20240711.drv' failed with exit code 2;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/yi3d68fv07hf03c4fjlx78dx0mz9wxb1-source
       > source root is source/src
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash O=\$\(buildRoot\) CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOSTCC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOSTLD=/nix/store/qrw9mznq4p1135k53aa5g9saz229srf4-binutils-wrapper-2.42/bin/ld ARCH=x86_64 KERNELDIR=/nix/store/chalmld7wyb6r5n4cya0z5cyv509kfrg-linux-6.6.47-dev/lib/modules/6.6.47/build KERNEL_SOURCE_DIR=/nix/store/pb1d0qsnzxv8larpas16nbk5gfhdzpvf-linux-6.6.47.tar.xz apply-patches module
       > Makefile:80: ***
       > You're running a modern Linux Kernel (version 6.6.47).
       >
       > In order to build AmneziaWG kernel module for this kernel you must obtain sources of your kernel
       > by yourself and make a symlink to them into this directory:
       >
       >     ln -s <path to kernel sources> kernel
       >
       > After that please run make script again.  Stop.
       For full logs, run 'nix log /nix/store/ymg3ja2y99bnzvcy7m08c741anm25zpf-amneziawg-1.0.20240711.drv'.
```
it fails due to `$(KERNEL_SOURCE_DIR)` being an archive instead of directory

in (almost) minimal possible setup it still fails. i am currently trying to minimize it further to put it on gist
