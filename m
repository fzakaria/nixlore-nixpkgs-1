From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 26 Aug 2024 19:21:33 +0000
Message-ID: <292446.c2310908816@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2310908816
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```output
# ldd /run/opengl-driver/lib/libGLX_mesa.so.0                                                                               % 
	linux-vdso.so.1 (0x00007ffff672a000)
	libglapi.so.0 => /nix/store/99d264df76fpf8f9kjxk8hlq2yl844ka-mesa-24.0.7/lib/libglapi.so.0 (0x00007f016cc6f000)
	libdrm.so.2 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm.so.2 (0x00007f016cc57000)
	libX11.so.6 => /nix/store/xlksr740029q3yzh0mmvacjwv9cwqqaq-libX11-1.8.9/lib/libX11.so.6 (0x00007f016cb12000)
	libxcb-glx.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-glx.so.0 (0x00007f016caf2000)
	libxcb.so.1 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb.so.1 (0x00007f016cac7000)
	libX11-xcb.so.1 => /nix/store/xlksr740029q3yzh0mmvacjwv9cwqqaq-libX11-1.8.9/lib/libX11-xcb.so.1 (0x00007f016cac2000)
	libxcb-dri2.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-dri2.so.0 (0x00007f016cabb000)
	libXext.so.6 => /nix/store/9p6ijsflr46xa47j3a94vzj4x4gaz6rf-libXext-1.3.6/lib/libXext.so.6 (0x00007f016caa6000)
	libXfixes.so.3 => /nix/store/mryz4h0g7rvv3s32svlvg3hf9zrvhy8c-libXfixes-6.0.1/lib/libXfixes.so.3 (0x00007f016ca9c000)
	libXxf86vm.so.1 => /nix/store/wjlvw15d7rmzc54nj3mh5rydh1mz2sf0-libXxf86vm-1.1.5/lib/libXxf86vm.so.1 (0x00007f016ca94000)
	libxcb-shm.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-shm.so.0 (0x00007f016ca8f000)
	libexpat.so.1 => /nix/store/jip69x48akq4idywgxl4h6q4n6mw6pf1-expat-2.6.2/lib/libexpat.so.1 (0x00007f016ca64000)
	libxshmfence.so.1 => /nix/store/a6vbhp0s5mx7v8mx0i5cfbh6gjzabj03-libxshmfence-1.3.2/lib/libxshmfence.so.1 (0x00007f016ca5f000)
	libxcb-randr.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-randr.so.0 (0x00007f016ca4b000)
	libxcb-dri3.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-dri3.so.0 (0x00007f016ca44000)
	libxcb-present.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-present.so.0 (0x00007f016ca3e000)
	libxcb-sync.so.1 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-sync.so.1 (0x00007f016ca36000)
	libxcb-xfixes.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-xfixes.so.0 (0x00007f016ca2c000)
	libm.so.6 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libm.so.6 (0x00007f016c947000)
	libc.so.6 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libc.so.6 (0x00007f016c75a000)
	libpthread.so.0 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libpthread.so.0 (0x00007f016c755000)
	libXau.so.6 => /nix/store/mkqbn73bmsmzrjci9a0d9v05marxicq7-libXau-1.0.11/lib/libXau.so.6 (0x00007f016c750000)
	libXdmcp.so.6 => /nix/store/ss9lsngs4s2snik03s6l7rhi4nykixkx-libXdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007f016c748000)
	/nix/store/9v5d40jyvmwgnq1nj8f19ji2rcc5dksd-glibc-2.37-45/lib64/ld-linux-x86-64.so.2 (0x00007f016cd22000)
```

```output
# ldd /run/opengl-driver/lib/dri/swrast_dri.so                                                                              % 
	linux-vdso.so.1 (0x00007ffe613ab000)
	libglapi.so.0 => /nix/store/99d264df76fpf8f9kjxk8hlq2yl844ka-mesa-24.0.7/lib/libglapi.so.0 (0x00007fb701041000)
	libdrm.so.2 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm.so.2 (0x00007fb701029000)
	libLLVM-17.so => /nix/store/1rfa1p1yinw2zys5p224lf49xsd3za3d-llvm-17.0.6-lib/lib/libLLVM-17.so (0x00007fb6f6400000)
	libexpat.so.1 => /nix/store/jip69x48akq4idywgxl4h6q4n6mw6pf1-expat-2.6.2/lib/libexpat.so.1 (0x00007fb700ffc000)
	libz.so.1 => /nix/store/v2ny69wp81ch6k4bxmp4lnhh77r0n4h1-zlib-1.3.1/lib/libz.so.1 (0x00007fb6f63e2000)
	libzstd.so.1 => /nix/store/4xr9868xjcvyqz6jjzrp5snr19afq3bf-zstd-1.5.6/lib/libzstd.so.1 (0x00007fb6f6310000)
	libxcb-dri3.so.0 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb-dri3.so.0 (0x00007fb6fedf9000)
	libsensors.so.5 => /nix/store/n41j6j71l8xiplzqxmdxf9fw4rfy27qb-lm-sensors-3.6.0/lib/libsensors.so.5 (0x00007fb6fede8000)
	libdrm_radeon.so.1 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm_radeon.so.1 (0x00007fb6f6302000)
	libelf.so.1 => /nix/store/i7p108mj9mkwgb0c7cz9n3xzkqkpdlb0-elfutils-0.191/lib/libelf.so.1 (0x00007fb6f62e6000)
	libdrm_amdgpu.so.1 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm_amdgpu.so.1 (0x00007fb6f62da000)
	libdrm_nouveau.so.2 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm_nouveau.so.2 (0x00007fb6f62cf000)
	libdrm_intel.so.1 => /nix/store/rkb4i88x6wx8han8slmydqs7nrdvnd3q-libdrm-2.4.120/lib/libdrm_intel.so.1 (0x00007fb6f62a9000)
	libstdc++.so.6 => /nix/store/p44qan69linp3ii0xrviypsw2j4qdcp2-gcc-13.2.0-lib/lib/libstdc++.so.6 (0x00007fb6f6000000)
	libm.so.6 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libm.so.6 (0x00007fb6f5f1d000)
	libgcc_s.so.1 => /nix/store/p44qan69linp3ii0xrviypsw2j4qdcp2-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007fb6f6284000)
	libc.so.6 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libc.so.6 (0x00007fb6f5d30000)
	libffi.so.8 => /nix/store/4g5w7fpyn7f1iw1n6l9lcvciz21icmb5-libffi-3.4.6/lib/libffi.so.8 (0x00007fb6f6271000)
	librt.so.1 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/librt.so.1 (0x00007fb6f626c000)
	libdl.so.2 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libdl.so.2 (0x00007fb6f6267000)
	libncursesw.so.6 => /nix/store/7ka1d6qli0bci8d1k9b7zw0jrd2s2q1k-ncurses-6.4/lib/libncursesw.so.6 (0x00007fb6f5cbc000)
	libxml2.so.2 => /nix/store/4ns3cjaf3vvkwp08g007hjqllfajnq23-libxml2-2.12.7/lib/libxml2.so.2 (0x00007fb6f5b5c000)
	/nix/store/9v5d40jyvmwgnq1nj8f19ji2rcc5dksd-glibc-2.37-45/lib64/ld-linux-x86-64.so.2 (0x00007fb701077000)
	libxcb.so.1 => /nix/store/1x7bz4g7p0cz62y84x5m9jl89j0rpkih-libxcb-1.17.0/lib/libxcb.so.1 (0x00007fb6f5b31000)
	libXau.so.6 => /nix/store/mkqbn73bmsmzrjci9a0d9v05marxicq7-libXau-1.0.11/lib/libXau.so.6 (0x00007fb6f5b2c000)
	libXdmcp.so.6 => /nix/store/ss9lsngs4s2snik03s6l7rhi4nykixkx-libXdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007fb6f5b24000)
	liblzma.so.5 => /nix/store/m55z476dllpljb3ipcy87r7whjb8qiiy-xz-5.4.7/lib/liblzma.so.5 (0x00007fb6f5af5000)
	libbz2.so.1 => /nix/store/b5jymh5kq8l3cam1yx2qypf7cjdhgil5-bzip2-1.0.8/lib/libbz2.so.1 (0x00007fb6f5ae2000)
	libpciaccess.so.0 => /nix/store/fyivvs918asibf8x1wgfdrz20al29pa2-libpciaccess-0.18.1/lib/libpciaccess.so.0 (0x00007fb6f5ad6000)
	libpthread.so.0 => /nix/store/dbcw19dshdwnxdv5q2g6wldj6syyvq7l-glibc-2.39-52/lib/libpthread.so.0 (0x00007fb6f5ad1000)
```
