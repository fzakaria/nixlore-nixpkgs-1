From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support libtheora
Date: Fri, 09 Feb 2024 22:34:24 +0000
Message-ID: <287300.c1936692300@nixpkgs.nixlore.dev>
In-Reply-To: <287300@nixpkgs.nixlore.dev>
References: <287300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287300#issuecomment-1936692300
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is [exactly what MSYS2 does](https://github.com/msys2/MINGW-packages/blob/c36052a370fe048a18d04d3a7f6209c0a751c413/mingw-w64-libtheora/PKGBUILD#L29-L30). Without it, the build fails with

```
/nix/store/fkvahdxdgk0s8576ww08wbb5ffmiws75-x86_64-w64-mingw32-binutils-2.40/bin/x86_64-w64-mingw32-ld: .libs/libtheoradec-1.dll.def:3: syntax error
/nix/store/fkvahdxdgk0s8576ww08wbb5ffmiws75-x86_64-w64-mingw32-binutils-2.40/bin/x86_64-w64-mingw32-ld:.libs/libtheoradec-1.dll.def: file format not recognized; treating as linker script
/nix/store/fkvahdxdgk0s8576ww08wbb5ffmiws75-x86_64-w64-mingw32-binutils-2.40/bin/x86_64-w64-mingw32-ld:.libs/libtheoradec-1.dll.def:2: syntax error
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:687: libtheoradec.la] Error 1
```

I think the patch can be upstreamed, since it's needed for MSYS2 as well and only touches files in `win32/xmingw32`, but upstream doesn't seem to be active: https://github.com/xiph/theora
