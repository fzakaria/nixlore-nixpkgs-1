From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.xorg.libpciaccess
Date: Sat, 11 May 2024 10:03:49 +0000
Message-ID: <310726.c2105660833@nixpkgs.nixlore.dev>
In-Reply-To: <310726@nixpkgs.nixlore.dev>
References: <310726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310726#issuecomment-2105660833
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED: src/libpciaccess.so.0.11.1
aarch64-unknown-linux-gnu-clang  -o src/libpciaccess.so.0.11.1 src/libpciaccess.so.0.11.1.p/common_bridge.c.o src/libpciaccess.so.0.11.1.p/common_iterator.c.o src/libpciaccess.so.0.11.1.p/common_init.c.o src/libpciaccess.so.0.11.1.p/common_interface.c.o src/libpciaccess.so.0.11.1.p/common_io.c.o src/libpciaccess.so.0.11.1.p/common_capability.c.o src/libpciaccess.so.0.11.1.p/common_device_name.c.o src/libpciaccess.so.0.11.1.p/common_map.c.o src/libpciaccess.so.0.11.1.p/linux_sysfs.c.o src/libpciaccess.so.0.11.1.p/linux_devmem.c.o src/libpciaccess.so.0.11.1.p/common_vgaarb.c.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libpciaccess.so.0 -L/nix/store/k7znyh6bii9bklasnlrn8xlli0rwgvy6-zlib-aarch64-unknown-linux-gnu-1.3.1/lib -lz
aarch64-unknown-linux-gnu-ld: error: unable to find library -lz
```

I believe this is addressed by #307540 (without `--undefined-version` zlib's configure script detects "no shared library support" and doesn't produce `libz.so`, leading to this error in rdeps).
