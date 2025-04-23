From: "enkerewpo" <enkerewpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rt-tests: cross compile error "gcc not found"
Date: Wed, 23 Apr 2025 04:29:25 +0000
Message-ID: <401023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401023
X-GitHub-Login: enkerewpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm trying to cross compile loongarch64 target binaries for `rt-tests` and got:
```
...
  /nix/store/2g9bmrhlis44pkzj6d9paqacp32vskhb-ext4-fs.img.drv
building '/nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv'...
error: builder for '/nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv' failed with exit code 2;
       last 25 log lines:
       > build flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash prefix=\$\(out\) DESTDIR= PYLIB=\$\(out\)/lib/python3.12/site-packages
       > Makefile:48: libcpupower is missing, building without --deepest-idle-state support.
       > Makefile:49: Please install libcpupower-dev/kernel-tools-libs-devel
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > Makefile:48: libcpupower is missing, building without --deepest-idle-state support.
       > Makefile:49: Please install libcpupower-dev/kernel-tools-libs-devel
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > gcc -D VERSION=2.8 -c src/cyclictest/cyclictest.c -Wall -Wno-nonnull -Wextra -Wno-sign-compare -O2 -g -D_GNU_SOURCE -Isrc/include -o bld/cyclictest.o
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > make: *** [Makefile:122: bld/cyclictest.o] Error 127
       For full logs, run:
         nix-store -l /nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv
error: 1 dependencies of derivation '/nix/store/dglmm68qwga8nmrppzsk27n715lgnfbq-loongarch64-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mcbnizgmv24ngcsz0lzzcwd92259l64z-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2g9bmrhlis44pkzj6d9paqacp32vskhb-ext4-fs.img.drv' failed to build
[ERROR] Failed to build Nix rootfs, failed command: nix-build --impure --show-trace --no-sandbox --log-format bar -A image --out-link nix-rootfs/rootfs.ext4
(base) ➜  linux-dev git:(main) 
```
a draft fix for cross compiling rt-tests: #401020 

### Steps to reproduce

clone `https://github.com/enkerewpo/nix-loongarch64` and run `nix-build -A image`.
since this repo uses local nixpkgs (and I already patch it locally), if you want to reproduce the problem, you can change the `default.nix` to use `nixpkgs-unstable` to get the "gcc not found" errors.

current `default.nix`:
```nix
{ pkgs ? import ../nixpkgs {} }:

let
  makeExt4FsPath = ../nixpkgs/nixos/lib/make-ext4-fs.nix;
  loongarch64Pkgs = pkgs.pkgsCross.loongarch64-linux;
  rootfsContent = import ./nix-config/minimal.nix { pkgs = loongarch64Pkgs; };
  storePaths = pkgs.lib.unique (pkgs.lib.concatMap (pkg: 
    [pkg] ++ (pkg.runtimeDependencies or [])
  ) [rootfsContent]);
  rootfsImage = pkgs.callPackage makeExt4FsPath ({
    storePaths = storePaths;
    volumeLabel = "NIXOS_LOONGARCH64";
  });
in {
  rootfs = rootfsContent;
  image = rootfsImage;
} 
```

`minimal.nix`:
```nix
{ pkgs }:

let qemu_kvm_loongarch = pkgs.qemu_kvm.override {
  minimal = true;
};

in

pkgs.buildEnv {
  name = "loongarch64-rootfs";
  paths = with pkgs; [
    busybox
    coreutils
    bash
    curl
    findutils
    gnugrep
    gnused
    gnutar
    gzip
    binutils
    fastfetch
    glibc
    zlib
    pciutils
    vim
    systemd
    perf-tools
    file
    qemu_kvm_loongarch
    rt-tests
    libvirt
  ];

  extraOutputsToInstall = [ "dev" "bin" "out" "man" ];
  pathsToLink = [ "/bin" "/sbin" "/lib" "/share" "/etc" "/share/man" ];
  buildInputs = with pkgs; [ gcc binutils ];
  postBuild = builtins.readFile ./post-build.sh;
} 
```

### Expected behaviour

should find the corresponding `gcc` for the cross compile target

### Screenshots

_No response_

### Relevant log output

```console
(base) ➜  linux-dev git:(main) ./build.sh rootfs
[INFO] Using Linux source: linux-git
[INFO] Initializing submodules
[INFO] Submodules:
 7d05e5e77b525a76bffdcd87fdd2c401232f705a linux-git (v6.15-rc2-493-g7d05e5e77)
 2762c8c85231d92183cce12393642ec1781e895f nixpkgs (2762c8c85231)
[INFO] Using LLVM toolchain
[INFO] LLVM toolchain configuration:
[INFO]   CLANG: /home/wheatfox/tryredox/clang+llvm-18.1.8-x86_64-linux-gnu-ubuntu-18.04/bin/clang
[INFO]   LLD: /home/wheatfox/tryredox/clang+llvm-18.1.8-x86_64-linux-gnu-ubuntu-18.04/bin/ld.lld
[INFO]   OBJCOPY: /home/wheatfox/tryredox/clang+llvm-18.1.8-x86_64-linux-gnu-ubuntu-18.04/bin/llvm-objcopy
[INFO]   READELF: /home/wheatfox/tryredox/clang+llvm-18.1.8-x86_64-linux-gnu-ubuntu-18.04/bin/llvm-readelf
[INFO]   OBJDUMP: /home/wheatfox/tryredox/clang+llvm-18.1.8-x86_64-linux-gnu-ubuntu-18.04/bin/llvm-objdump
[INFO] Building rootfs
[INFO] Setting up Nix rootfs configuration
[INFO] Using Nix configuration from nix-config
[INFO] Building Nix rootfs for loongarch64-linux
these 96 derivations will be built:
  /nix/store/kz2a806npkrg3rrpra3v33g36h5w43gh-xorgproto-loongarch64-unknown-linux-gnu-2024.1.drv
  /nix/store/qaq6pr21g6hdj9m27gmzz3qcy6v4fphm-libXau-loongarch64-unknown-linux-gnu-1.0.12.drv
  /nix/store/rfz6n9xvampad28d380d47j25gn9539c-xcb-proto-loongarch64-unknown-linux-gnu-1.17.0.drv
  /nix/store/y5c0j8l7a0hki97c2nii1sh0xrprk7l3-libXdmcp-loongarch64-unknown-linux-gnu-1.1.5.drv
  /nix/store/c1zhp32f1scmdv004zrw7hcx0b9h2ggs-libxcb-loongarch64-unknown-linux-gnu-1.17.0.drv
  /nix/store/g0shk7x79625xgy6wywkr4f4bqyf1lxy-xtrans-loongarch64-unknown-linux-gnu-1.6.0.drv
  /nix/store/w05wdnqyyvlfzdh75kwxsf2sy0af3d1i-libX11-loongarch64-unknown-linux-gnu-1.8.12.drv
  /nix/store/flbwp7vi1v7apa84gx2s4x29dqk9rs20-libXext-loongarch64-unknown-linux-gnu-1.3.6.drv
  /nix/store/g7cvg74xsyr87jzr2jg4qwc9znifpqsx-libXrender-loongarch64-unknown-linux-gnu-0.9.12.drv
  /nix/store/bx61j0syyjk7x2xhyzv8zw21j22gfrv9-cairo-loongarch64-unknown-linux-gnu-1.18.2.drv
  /nix/store/rcrmv7y8gilaayxgczpv2ya2pl79kffl-absolute_gir_path.patch.drv
  /nix/store/ybc8chbc5pjl28iiy2dpyfvk3cqkrwgr-gobject-introspection-loongarch64-unknown-linux-gnu-1.82.0.drv
  /nix/store/mi1dc6d2i7zf9kv01s4cfqxp79i5bajb-gobject-introspection-wrapped-1.82.0.drv
  /nix/store/b157bxa8b2yfy3772z1s8bss40ipqm0k-vala-loongarch64-unknown-linux-gnu-0.56.17.drv
  /nix/store/4lrbcaanm0azyjwbx1pra5zs0h9w501m-libICE-loongarch64-unknown-linux-gnu-1.1.2.drv
  /nix/store/4d7a66mpwi3kl86wnjz05y70nwd1bdng-libSM-loongarch64-unknown-linux-gnu-1.2.5.drv
  /nix/store/82yzhdjcjx2mxx7cv5nz86n5kdk1vcca-go-1.24.2.drv
  /nix/store/bxyjpxb6vwqg3m0mqb28rsw8ad2nn3fh-libcap-loongarch64-unknown-linux-gnu-2.75.drv
  /nix/store/6mm5qzwjwp81y91kih3zcv1n1gd753g3-systemd-minimal-loongarch64-unknown-linux-gnu-257.3.drv
  /nix/store/lzz9phw5sxkadqvri1dl2rf828xls3wk-dbus-loongarch64-unknown-linux-gnu-1.14.10.drv
  /nix/store/9hjamgj8hcpybr0zz1yasj1413zyf8k8-dconf-loongarch64-unknown-linux-gnu-0.40.0.drv
  /nix/store/di3c30d4mvxq5vjvzcbnjvkagd92fqac-libXfixes-loongarch64-unknown-linux-gnu-6.0.1.drv
  /nix/store/18j7vj64wdlgmdlhlb8h01s2qqk3inim-libXi-loongarch64-unknown-linux-gnu-1.8.2.drv
  /nix/store/2f6v05xzrx263lqf5v9m6h2d76yjnlzz-libXdamage-loongarch64-unknown-linux-gnu-1.1.6.drv
  /nix/store/5if7zzfyai1v3gazc6v40vx7gm7q0s9w-libXinerama-loongarch64-unknown-linux-gnu-1.1.5.drv
  /nix/store/60nx2r0nzwv2lv5530zsl48yx27c46fg-gdk-pixbuf-loongarch64-unknown-linux-gnu-2.42.12.drv
  /nix/store/d4r5gk8i144qb4rw7xvkc7h19wx8xy5r-libXcursor-loongarch64-unknown-linux-gnu-1.2.3.drv
  /nix/store/hf9g9yhjl8xyhr0jbb9s9wxia7114hv4-libXcomposite-loongarch64-unknown-linux-gnu-0.4.6.drv
  /nix/store/ifijcmpil2hv4k1xb9gn1mcwxrrdgadv-gsettings-desktop-schemas-loongarch64-unknown-linux-gnu-47.1.drv
  /nix/store/k7lfhr8l88bxsm691b4sc1qhbkcnn2y4-libXrandr-loongarch64-unknown-linux-gnu-1.5.4.drv
  /nix/store/g3ndh7z5p9jrjmyk4si6vl0y1lml898w-avahi-loongarch64-unknown-linux-gnu-0.8.drv
  /nix/store/1ss1f6i3fd0mi6kjaznj6w1nfka1bkz8-systemd-minimal-libs-loongarch64-unknown-linux-gnu-257.3.drv
  /nix/store/gizs8hbm3w1djg2nx2yi96mxmbjc4z0f-libusb-loongarch64-unknown-linux-gnu-1.0.28.drv
  /nix/store/65jlhmqgr54860vxn2shg543yazbl92j-uthash-loongarch64-unknown-linux-gnu-2.3.0.drv
  /nix/store/0d7fs43ry5jzyfqnqlv2b81ma4vdsw81-tpm2-tss-loongarch64-unknown-linux-gnu-4.1.3.drv
  /nix/store/vldxvjc8yvziwfs6zzxjnx0gab1nvj8x-lvm2-loongarch64-unknown-linux-gnu-2.03.31.drv
  /nix/store/qqczflngnddxasp49b5jxdpid182mrmj-cryptsetup-loongarch64-unknown-linux-gnu-2.7.5.drv
  /nix/store/30f0pikddjkw0qx1ixdpyv934pghfn8i-pcsclite-loongarch64-unknown-linux-gnu-2.3.0.drv
  /nix/store/y7n2wa38jrmbbmclkbflnk9srmmpg6ls-libfido2-loongarch64-unknown-linux-gnu-1.15.0.drv
  /nix/store/xm3rqq4gd7nxsfc1gfprfppab9z2hcap-systemd-loongarch64-unknown-linux-gnu-257.3.drv
  /nix/store/psnphizlmq3p2qqjsy6dz6jlsgq9bxgk-cups-loongarch64-unknown-linux-gnu-2.4.11.drv
  /nix/store/g8lsng07vin7n11aisbn86i1pd48lkmh-libXtst-loongarch64-unknown-linux-gnu-1.2.5.drv
  /nix/store/qjyl9ch6v8ps1alsc9va5wzl66iawx48-at-spi2-core-loongarch64-unknown-linux-gnu-2.54.1.drv
  /nix/store/6j0byzndcp2ljqmd9hl2h39cq7wfab3i-harfbuzz-loongarch64-unknown-linux-gnu-10.2.0.drv
  /nix/store/pz45kn9kn7jbgvnj4dmp48hs6ffz424v-libXft-loongarch64-unknown-linux-gnu-2.3.8.drv
  /nix/store/rx7wwr3ayw8n4mqmjfddvgbx1kxxbxjv-pango-loongarch64-unknown-linux-gnu-1.56.2.drv
  /nix/store/zzaplg22zi8cr67kifh2gh4ka9s4vfij-libglvnd-loongarch64-unknown-linux-gnu-1.7.0.drv
  /nix/store/v16s7krw9ifz9dmpcw4a74zspvl39fq1-libepoxy-loongarch64-unknown-linux-gnu-1.5.10.drv
  /nix/store/vs6j13my7d29460p0wv3wzsgyirkba7v-wayland-protocols-loongarch64-unknown-linux-gnu-1.42.drv
  /nix/store/v5ykyiard5s5svfr37826r14yirn9qin-xkeyboard-config-loongarch64-unknown-linux-gnu-2.44.drv
  /nix/store/wl1jka5y85pjjrjzcyi2dgm9p2z83b0x-libxkbcommon-loongarch64-unknown-linux-gnu-1.8.1.drv
  /nix/store/aflnacwr66iip2pjk7cgb4xc89xmpgh8-gtk+3-loongarch64-unknown-linux-gnu-3.24.49.drv
  /nix/store/gccrxldqbab47pxgpacwdsd9cbkc2mi1-xxHash-loongarch64-unknown-linux-gnu-0.8.3.drv
  /nix/store/b8a9nv7ib5f4w63vpakl90j3c1idkjqx-dav1d-loongarch64-unknown-linux-gnu-1.5.1.drv
  /nix/store/cprz8frchnnpd40whibnm6aca0xdh0gi-gdk-pixbuf-loader-loaders-wrapped.drv
  /nix/store/b9w5pwf6qgh99wx0gh53wk8i0pk14585-librsvg-loongarch64-unknown-linux-gnu-2.59.2.drv
  /nix/store/5llca56l61r6hsqg5n1l9vkdm8dynpw5-wrap-gapps-hook.drv
  /nix/store/3wfmchkh9f8n0vn8rwhd2r9n0071c84a-libxfce4util-loongarch64-unknown-linux-gnu-4.20.1.drv
  /nix/store/00pdp4bizza5mpd70vwixx8f26g1c5mi-xfconf-loongarch64-unknown-linux-gnu-4.20.0.drv
  /nix/store/06sifqdlmga8i0nxzpy6pqd8gjqm5rqi-openldap-loongarch64-unknown-linux-gnu-2.6.9.drv
  /nix/store/5bf5zlh8jha7naxzf8w3n8s6w1ygmxzq-validate-pkg-config.drv
  /nix/store/rdbwlr9k0lp2av2fr1zdw0z4aa05dd1y-duktape-loongarch64-unknown-linux-gnu-2.7.0.drv
  /nix/store/28c1qprr9xwbrsky7jck2jh9fwwkbzmz-polkit-loongarch64-unknown-linux-gnu-126.drv
  /nix/store/b3nsba3zrvggciflm5kqv8la0a9v3bmf-htop-loongarch64-unknown-linux-gnu-3.4.1.drv
  /nix/store/c2r7mvk6ng9mpp9p6wlymaikwh042rc8-qemu-host-cpu-only-loongarch64-unknown-linux-gnu-9.2.2.drv
  /nix/store/6r2ylcgx361drrw1cnwi27hm6mdhm6ic-parted-loongarch64-unknown-linux-gnu-3.6.drv
  /nix/store/bk0c8jk6zm47ciwq23106v03nwphwgn6-smartmontools-loongarch64-unknown-linux-gnu-7.4.drv
  /nix/store/hnahhp3nh7crxzp35h64zmnvrvijpcn3-util-linux-loongarch64-unknown-linux-gnu-2.40.4.drv
  /nix/store/pfks4rgzrskldshq7bpi14hyqz3mwd9x-nfs-utils-loongarch64-unknown-linux-gnu-2.7.1.drv
  /nix/store/gxy1y6nrqfzzacwhlgrp1jjqaysw4h2m-zfs-user-2.3.1-loongarch64-unknown-linux-gnu.drv
  /nix/store/h4gr0kv48slp6swn7fi16jpqbkglcnrv-openssh-loongarch64-unknown-linux-gnu-9.9p2.drv
  /nix/store/7bwhcjz0x9jsq86g1hq54j2nds8b8wcp-jansson-loongarch64-unknown-linux-gnu-2.14.drv
  /nix/store/qay9vbmyh5agcj8m7xfqfi2rqsc7y0jq-nftables-loongarch64-unknown-linux-gnu-1.1.1.drv
  /nix/store/s3r2lnbkayy54rwzbgp3mzsalvn3jg8q-dnsmasq-loongarch64-unknown-linux-gnu-2.91.drv
  /nix/store/sr1mzwhfpmyfnw5nwhibairmdgk0w15j-0002-substitute-zfs-and-zpool-commands.patch.drv
  /nix/store/430dgi3kfsxgl7yp3xkvaw7mzk48znsj-procps-loongarch64-unknown-linux-gnu-4.0.4.drv
  /nix/store/xhvzgbmvjps6dvbx3sddz2ik7s0y82f1-pm-utils-loongarch64-unknown-linux-gnu-1.4.1.drv
  /nix/store/ik8cjmkclwjc9mk7lv8m7q13dv8wsic2-libvirt-loongarch64-unknown-linux-gnu-11.0.0.drv
  /nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv
  /nix/store/cl3wh35hgq1xaq3ff6aymz15ws25spnm-speexdsp-loongarch64-unknown-linux-gnu-1.2.1.drv
  /nix/store/4c5g12x8jhbjvqin03q32b58fs7z4xfh-libpulseaudio-loongarch64-unknown-linux-gnu-17.0.drv
  /nix/store/aavq9d74si4xq845fki68gpv5lpbmikd-vulkan-headers-loongarch64-unknown-linux-gnu-1.4.309.0.drv
  /nix/store/br3iqj116vqvsxg47vknc9gqdim7xhc1-vulkan-loader-loongarch64-unknown-linux-gnu-1.4.309.0.drv
  /nix/store/wijz9j7dx1rviyxw8v1yklqwsqzpym0x-x265-loongarch64-unknown-linux-gnu-4.1.drv
  /nix/store/393zraymka03as239maapbaaz6w5v4zr-libheif-loongarch64-unknown-linux-gnu-1.19.7.drv
  /nix/store/4i4982ha2k7can5vp7n84jp598ns2sx2-libjxl-loongarch64-unknown-linux-gnu-0.11.1.drv
  /nix/store/vh4y4ijdj875f4anwn548a0x6c8igq6p-libXt-loongarch64-unknown-linux-gnu-1.3.1.drv
  /nix/store/bx9f41myjrbzqsyjz7gc5y7v731knpaw-imagemagick-loongarch64-unknown-linux-gnu-7.1.1-47.drv
  /nix/store/bm2sjg4krplhxs15rlmk40wnxzss9qnh-libavif-loongarch64-unknown-linux-gnu-1.2.1.drv
  /nix/store/nnawk4k372d5nbivx6dcpzwz1v06n0k9-chafa-loongarch64-unknown-linux-gnu-1.14.5.drv
  /nix/store/qw2d6hy1zbqcv30qmkbcj7k2gf8zj25x-libgudev-loongarch64-unknown-linux-gnu-238.drv
  /nix/store/xnf7lmdy1liiqz6b45jdji5flhqns0v7-ddcutil-loongarch64-unknown-linux-gnu-2.2.0.drv
  /nix/store/z0s2n4sb14j4yv1cv122yfjah3ckn3vn-fastfetch-loongarch64-unknown-linux-gnu-2.41.0.drv
  /nix/store/dglmm68qwga8nmrppzsk27n715lgnfbq-loongarch64-rootfs.drv
  /nix/store/mcbnizgmv24ngcsz0lzzcwd92259l64z-closure-info.drv
  /nix/store/2g9bmrhlis44pkzj6d9paqacp32vskhb-ext4-fs.img.drv
building '/nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv'...
error: builder for '/nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv' failed with exit code 2;
       last 25 log lines:
       > build flags: SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash prefix=\$\(out\) DESTDIR= PYLIB=\$\(out\)/lib/python3.12/site-packages
       > Makefile:48: libcpupower is missing, building without --deepest-idle-state support.
       > Makefile:49: Please install libcpupower-dev/kernel-tools-libs-devel
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > Makefile:48: libcpupower is missing, building without --deepest-idle-state support.
       > Makefile:49: Please install libcpupower-dev/kernel-tools-libs-devel
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > gcc -D VERSION=2.8 -c src/cyclictest/cyclictest.c -Wall -Wno-nonnull -Wextra -Wno-sign-compare -O2 -g -D_GNU_SOURCE -Isrc/include -o bld/cyclictest.o
       > /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash: line 1: gcc: command not found
       > make: *** [Makefile:122: bld/cyclictest.o] Error 127
       For full logs, run:
         nix-store -l /nix/store/x98nw7dn6d15pqci1i30aklk60h7v74n-rt-tests-loongarch64-unknown-linux-gnu-2.8.drv
error: 1 dependencies of derivation '/nix/store/dglmm68qwga8nmrppzsk27n715lgnfbq-loongarch64-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mcbnizgmv24ngcsz0lzzcwd92259l64z-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2g9bmrhlis44pkzj6d9paqacp32vskhb-ext4-fs.img.drv' failed to build
[ERROR] Failed to build Nix rootfs, failed command: nix-build --impure --show-trace --no-sandbox --log-format bar -A image --out-link nix-rootfs/rootfs.ext4
(base) ➜  linux-dev git:(main)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-32-amd64, Debian GNU/Linux, 12 (bookworm), 20240831T094530Z`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hk6qzjbqrvm6wmdj37pl7k5ip9iypbay-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401023
