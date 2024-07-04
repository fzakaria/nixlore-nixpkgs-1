From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KOReader segmentation fault
Date: Thu, 04 Jul 2024 18:16:51 +0000
Message-ID: <316621.c2209428353@nixpkgs.nixlore.dev>
In-Reply-To: <316621@nixpkgs.nixlore.dev>
References: <316621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316621#issuecomment-2209428353
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stack trace isn't very helpful because of the Lua runtime:

```
Stack trace of thread 519576:
#0  0x00007fb2649d45be free (libc.so.6 + 0x9e5be)
#1  0x00007fb23d02e00a ZSTD_compress (/nix/store/4hscmwibkgq7lpg26sdz19mhw12l74bh-koreader-2024.04/lib/koreader/libs/libzstd.so.1 + 0x2e00a)
#2  0x0000000000471009 n/a (luajit-2.1.1713773202 + 0x71009)
#3  0x000000000044f453 n/a (luajit-2.1.1713773202 + 0x4f453)
#4  0x000000000044fc6d n/a (luajit-2.1.1713773202 + 0x4fc6d)
#5  0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#6  0x000000000045fcbe n/a (luajit-2.1.1713773202 + 0x5fcbe)
#7  0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#8  0x000000000045fcbe n/a (luajit-2.1.1713773202 + 0x5fcbe)
#9  0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#10 0x000000000045fcbe n/a (luajit-2.1.1713773202 + 0x5fcbe)
#11 0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#12 0x000000000045fcbe n/a (luajit-2.1.1713773202 + 0x5fcbe)
#13 0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#14 0x000000000046187c n/a (luajit-2.1.1713773202 + 0x6187c)
#15 0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#16 0x000000000046187c n/a (luajit-2.1.1713773202 + 0x6187c)
#17 0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#18 0x00000000004600fc lua_pcall (luajit-2.1.1713773202 + 0x600fc)
#19 0x000000000040587b n/a (luajit-2.1.1713773202 + 0x587b)
#20 0x0000000000406aaf n/a (luajit-2.1.1713773202 + 0x6aaf)
#21 0x000000000046eb7b n/a (luajit-2.1.1713773202 + 0x6eb7b)
#22 0x000000000046027d lua_cpcall (luajit-2.1.1713773202 + 0x6027d)
#23 0x00000000004056da main (luajit-2.1.1713773202 + 0x56da)
#24 0x00007fb26496010e __libc_start_call_main (libc.so.6 + 0x2a10e)
#25 0x00007fb2649601c9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a1c9)
#26 0x0000000000405755 _start (luajit-2.1.1713773202 + 0x5755)
```

But at least we know it's failing at the built-in libzstd call with `~/.config/koreader/cache/fontlist/fontinfo.dat` now.
