From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] mesa: fix building with llvm
Date: Fri, 26 Jul 2024 15:46:24 +0000
Message-ID: <330112.rc1693279841@nixpkgs.nixlore.dev>
In-Reply-To: <330112.rc1693271606@nixpkgs.nixlore.dev>
References: <330112@nixpkgs.nixlore.dev> <330112.rc1693271606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330112#discussion_r1693279841
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -171,6 +171,8 @@ in stdenv.mkDerivation {
>    # Needed to discover llvm-config for cross
>    preConfigure = ''
>      PATH=${llvmPackages.libllvm.dev}/bin:$PATH
> +  '' + lib.optionalString (stdenv.targetPlatform.useLLVM or false) ''
> +    export PKG_CONFIG_PATH_FOR_BUILD="${glslang}/lib/pkgconfig:$PKG_CONFIG_PATH_FOR_BUILD"

We do not want to use the `buildPackages.glslang` one in here or else we'll have the same exact problem. When I ran with `--keep-failed`, I checked `env-vars`. I noticed this:
```
PKG_CONFIG_PATH=/nix/store/94l8qwjf7kl0zrjvia1d1ikvf9y10j8s-directx-headers-aarch64-unknown-linux-gnu-1.614.0/lib/pkgconfig:/nix/store/i5al8xm1q6qrqf02r4wkv847rm4gvn5s-elfutils-aarch64-unknown-linux-gnu-0.191-dev/lib/pkgconfig:/nix/store/mgcr6vc7fi4c2p42la17aia425fddawn-expat-aarch64-unknown-linux-gnu-2.6.2-dev/lib/pkgconfig:/nix/store/0q5ilk3nhsx5jqnszqnp6cmihb6dcih9-glslang-aarch64-unknown-linux-gnu-14.2.0-dev/lib/pkgconfig:/nix/store/ici9jj9d1s852i3zhg0m1bc9j4h4schr-libglvnd-aarch64-unknown-linux-gnu-1.7.0-dev/lib/pkgconfig:/nix/store/q154x7yz5whgxk9b6b1pb8qgkdaj25as-libomxil-bellagio-aarch64-unknown-linux-gnu-0.9.3/lib/pkgconfig:/nix/store/58pywap1ssfdw881z8b0dn54hvgg54bd-libunwind-aarch64-unknown-linux-gnu-1.8.1-dev/lib/pkgconfig:/nix/store/hmvbznbdgd58kan91fwjpblzrqxag6ar-xz-aarch64-unknown-linux-gnu-5.6.2-dev/lib/pkgconfig:/nix/store/j95i4p85jk6vigfjm5784w7i2la8b394-libva-minimal-aarch64-unknown-linux-gnu-2.21.0-dev/lib/pkgconfig:/nix/store/wp28y5axiai2jps7j6sgr80ixnrqr0wl-libvdpau-aarch64-unknown-linux-gnu-1.5-dev/lib/pkgconfig:/nix/store/2h023rpbz4hpxnnnpfc5c7bg9l6zlc3v-libX11-aarch64-unknown-linux-gnu-1.8.9-dev/lib/pkgconfig:/nix/store/d8mg7a9j03y3p560mzj5abncs6gavg56-xorgproto-aarch64-unknown-linux-gnu-2024.1/share/pkgconfig:/nix/store/gmlskrk4gn9amdcdmfz4jgqllkz6yxvi-libxcb-aarch64-unknown-linux-gnu-1.17.0-dev/lib/pkgconfig:/nix/store/1sm9bj3y41ngi7k71kwm2ysrnykm32bn-libXext-aarch64-unknown-linux-gnu-1.3.6-dev/lib/pkgconfig:/nix/store/d1ginwvvj1jvf61w39v91mm6pb8n545g-libXau-aarch64-unknown-linux-gnu-1.0.11-dev/lib/pkgconfig:/nix/store/389ncx10dh984gd2acfpj8x8mdiyl1k3-libXfixes-aarch64-unknown-linux-gnu-6.0.1-dev/lib/pkgconfig:/nix/store/bmv8ga1bdqj9y4mh3blcxqiylgyvs608-libXrandr-aarch64-unknown-linux-gnu-1.5.4-dev/lib/pkgconfig:/nix/store/h6w15y9pl0zbgl1mzn8c178rmvs08pbh-libXrender-aarch64-unknown-linux-gnu-0.9.11-dev/lib/pkgconfig:/nix/store/ijfanvnp8way688fsssgcgsz30p61032-libxshmfence-aarch64-unknown-linux-gnu-1.3.2-dev/lib/pkgconfig:/nix/store/07qc7nrx4hylysq74sgnznyysbhf5pki-libXxf86vm-aarch64-unknown-linux-gnu-1.1.5-dev/lib/pkgconfig:/nix/store/6ijqg91z7wczq7x5489v7fdh2bggkid1-libclc-aarch64-unknown-linux-gnu-17.0.6-dev/share/pkgconfig:/nix/store/5xwfqszywkcmydxaqlj416a3m5ppi9lf-ncurses-aarch64-unknown-linux-gnu-6.4.20221231-dev/lib/pkgconfig:/nix/store/g2fwl7dza62p3z7cqgq5ibchdzm142wm-zlib-aarch64-unknown-linux-gnu-1.3.1-dev/lib/pkgconfig:/nix/store/vggx100vnipq8ag4jkxh4a7vncbsxc3c-python3-aarch64-unknown-linux-gnu-3.12.4/lib/pkgconfig:/nix/store/8by1pi58fk512z5kf0z5jg2ka9nkpqpz-SPIRV-LLVM-Translator-aarch64-unknown-linux-gnu-17.0.0/lib/pkgconfig:/nix/store/9qgklbs8xbaphwxlggrv3l661lk46qsp-systemd-minimal-libs-aarch64-unknown-linux-gnu-255.6-dev/lib/pkgconfig:/nix/store/9qgklbs8xbaphwxlggrv3l661lk46qsp-systemd-minimal-libs-aarch64-unknown-linux-gnu-255.6-dev/share/pkgconfig:/nix/store/x4m0s5sv6mxy8md30fwgsfcpcdxsrm7q-valgrind-aarch64-unknown-linux-gnu-3.23.0-dev/lib/pkgconfig:/nix/store/js044qxnxd0h9cdfl79ard38af30rnf6-vulkan-loader-aarch64-unknown-linux-gnu-1.3.283.0-dev/lib/pkgconfig:/nix/store/3nz13n5l5ynib1h6w0pyxdnvk3mwj4ag-wayland-aarch64-unknown-linux-gnu-1.22.0-dev/lib/pkgconfig:/nix/store/92zvmmdgd9jmb3xkwkrfkbgbb2hbb7h2-wayland-aarch64-unknown-linux-gnu-1.22.0-bin/lib/pkgconfig:/nix/store/h6bj8mdrx76gkha9lygg82d1y5268viw-wayland-protocols-aarch64-unknown-linux-gnu-1.35/share/pkgconfig:/nix/store/kgk24rm4ymwzdzmci42mzybzdnxmk737-xcb-util-keysyms-aarch64-unknown-linux-gnu-0.4.1-dev/lib/pkgconfig:/nix/store/mgxkjrnj06xi9bkyqhip82q4d9ibczdc-zstd-aarch64-unknown-linux-gnu-1.5.6-dev/lib/pkgconfig:/nix/store/0zgrbzamr76wcij0gxilgciq4qd6vmph-libdrm-aarch64-unknown-linux-gnu-2.4.121-dev/lib/pkgconfig
PKG_CONFIG_PATH_FOR_BUILD=/nix/store/j1xfpwxj6nicm76jh6clw5vdclzd6r3z-libxcrypt-4.4.36/lib/pkgconfig:/nix/store/6i70zz7ack83r9ra2laql55sfm4pm1h6-file-5.45-dev/lib/pkgconfig:/nix/store/sz2facg15yq3ziqkidb1dkkglwzkkg8a-python3-3.12.4/lib/pkgconfig:/nix/store/sbj969nj6cqvbk3yfkqppk3z4qb9cjmr-glslang-14.2.0-dev/lib/pkgconfig:/nix/store/2ydkf3riz9wll8bn4gvd4qklp8q6g2d1-wayland-1.22.0-bin/lib/pkgconfig
```

I checked `pkg-config --debug --libs SPIRV-Tools` and it said the `/nix/store/sbj969nj6cqvbk3yfkqppk3z4qb9cjmr-glslang-14.2.0-dev/lib/pkgconfig/SPIRV-Tools.pc` was being used. Since `pkgsLLVM` changes the platforms, this would add in the target name into the derivation name. Since that name was not visible, this has been resulting in intel-clc linking with libc++ provided by `pkgsLLVM.stdenv` but also linking to `buildPackages.glslang` and since `buildPackages` is not LLVM, this is resulting in intel-clc linking both libc++ and libstdc++.

When I added that override to `PKG_CONFIG_PATH_FOR_BUILD` and ran `pkg-config --debug --libs SPIRV-Tools`, it then gave me `/nix/store/0q5ilk3nhsx5jqnszqnp6cmihb6dcih9-glslang-aarch64-unknown-linux-gnu-14.2.0-dev/lib/pkgconfig/SPIRV-Tools.pc` and that is the right glslang to link intel-clc with and the errors went away.
