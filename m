From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvloop: use system libuv
Date: Tue, 12 Nov 2024 22:02:54 +0000
Message-ID: <351870.c2471674753@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870#issuecomment-2471674753
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, here is what `ldd` says: (with my original patch)
```
> ldd /nix/store/viiqsdkziwnzpjj8bj98n3c2wplhs4ra-python3.11-uvloop-0.21.0/lib/python3.11/site-packages/uvloop/loop.cpython-311-x86_64-linux-gnu.so
        linux-vdso.so.1 (0x00007ffe599ba000)
        libuv.so.1 => /nix/store/if1558fw8f93v5h0fl5x8gbz17n6q682-libuv-1.48.0/lib/libuv.so.1 (0x00007fe6a2a22000)
        librt.so.1 => /nix/store/8kzsh7c6qj91kqc6dirylfl8vgd4sqwi-glibc-2.40-36/lib/librt.so.1 (0x00007fe6a2a1d000)
        libpthread.so.0 => /nix/store/8kzsh7c6qj91kqc6dirylfl8vgd4sqwi-glibc-2.40-36/lib/libpthread.so.0 (0x00007fe6a2a18000)
        libc.so.6 => /nix/store/8kzsh7c6qj91kqc6dirylfl8vgd4sqwi-glibc-2.40-36/lib/libc.so.6 (0x00007fe6a281f000)
        /nix/store/kpy2cyd05vdr6j1h200av81fnlxl1jw0-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007fe6a2c03000)
```
But I prefer your solution anyway, it is a lot cleaner.
