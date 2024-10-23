From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 12:43:59 +0000
Message-ID: <350598.c2432032618@nixpkgs.nixlore.dev>
In-Reply-To: <350598@nixpkgs.nixlore.dev>
References: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598#issuecomment-2432032618
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also great idea.

gamescope still fails to initialize sadly but the log spam is less annoying :) 

```
steam-run ldd /nix/store/2pi1m52z6cipcb1kir09sw2zb6cvkp69-mesa-24.2.4-drivers/lib/libvulkan_dzn.so
        linux-vdso.so.1 (0x000070e9c6664000)
        libz.so.1 => /nix/store/haci0d018njygwdga95bsbx8ww2iswy7-zlib-1.3.1/lib/libz.so.1 (0x000070e9c6640000)
        libzstd.so.1 => /nix/store/iq0g82wwi93fj8gd768pyha40vyg5gx8-zstd-1.5.6/lib/libzstd.so.1 (0x000070e9c656c000)
        libxcb.so.1 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb.so.1 (0x000070e9c5dd4000)
        libX11-xcb.so.1 => /nix/store/nicg80r560lxr1vzlrjcj401v98fwb7y-libX11-1.8.10/lib/libX11-xcb.so.1 (0x000070e9c6565000)
        libxcb-dri3.so.0 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-dri3.so.0 (0x000070e9c655e000)
        libxcb-present.so.0 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-present.so.0 (0x000070e9c5dce000)
        libxcb-xfixes.so.0 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-xfixes.so.0 (0x000070e9c5dc4000)
        libxcb-sync.so.1 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-sync.so.1 (0x000070e9c5db9000)
        libxcb-randr.so.0 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-randr.so.0 (0x000070e9c5da6000)
        libxcb-shm.so.0 => /nix/store/cv6gfvhz8s4fbxri7h297z61dgp4k8nv-libxcb-1.17.0/lib/libxcb-shm.so.0 (0x000070e9c5da1000)
        libxshmfence.so.1 => /nix/store/x1kczlg8l1r3lbiqijgw919l810rlybf-libxshmfence-1.3.2/lib/libxshmfence.so.1 (0x000070e9c5d9c000)
        libxcb-keysyms.so.1 => /nix/store/alpq25n8lzjm82lmnkmq60aywly282iz-xcb-util-keysyms-0.4.1/lib/libxcb-keysyms.so.1 (0x000070e9c5d97000)
        libwayland-client.so.0 => /nix/store/l741d824qd6gxyxbn25gg70bj0hr2nsc-wayland-1.23.1/lib/libwayland-client.so.0 (0x000070e9c5d82000)
        libdrm.so.2 => /nix/store/8rry6cr0rgb56qpz3axvhnwixw7pnqdb-libdrm-2.4.123/lib/libdrm.so.2 (0x000070e9c5d6a000)
        libudev.so.1 => /nix/store/cw7m8vly5kqgygrsy3yfishcavsaiqvp-systemd-minimal-libs-256.6/lib/libudev.so.1 (0x000070e9c5d10000)
        libexpat.so.1 => /nix/store/s1xy0y33nb5hbdxryxw3v070gb9a3lz9-expat-2.6.3/lib/libexpat.so.1 (0x000070e9c5ce3000)
        libstdc++.so.6 => /nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib/lib/libstdc++.so.6 (0x000070e9c5a00000)
        libm.so.6 => /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/libm.so.6 (0x000070e9c5919000)
        libgcc_s.so.1 => /nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib/lib/libgcc_s.so.1 (0x000070e9c5cbc000)
        libc.so.6 => /nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36/lib/libc.so.6 (0x000070e9c5720000)
        libXau.so.6 => /nix/store/1hjm6ivs0jmhs93g4x92pw1b1ixpkvg9-libXau-1.0.11/lib/libXau.so.6 (0x000070e9c5cb7000)
        libXdmcp.so.6 => /nix/store/xzbl9y7bsf658g6cvdp4nbyl6ma08mm4-libXdmcp-1.1.5/lib/libXdmcp.so.6 (0x000070e9c5caf000)
        libffi.so.8 => /nix/store/pmf31rbzvv618qirwmzppjb63wsrl4zi-libffi-3.4.6/lib/libffi.so.8 (0x000070e9c5c9c000)
        libcap.so.2 => /nix/store/d1mvzz1y3g1b8bjkmmmylxwrhyw5h370-libcap-2.70-lib/lib/libcap.so.2 (0x000070e9c5c90000)
        /nix/store/73cs2xw5zih3hfqvncs3j9cgprc5q7ff-glibc-multi-2.40-36/lib/ld-linux-x86-64.so.2 (0x000070e9c6666000)
```
