From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Tue, 05 Dec 2023 23:03:42 +0000
Message-ID: <271473.c1841768697@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1841768697
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind I was looking at libelf

the elfutils libelf.pc has zlib and libzstd in requires.private so it still shouldn't be necessary to propagate them?

```
prefix=/nix/store/3f2sdbc2lsapj5i0qvdd31d0chycc2ya-elfutils-0.190
exec_prefix=${prefix}
libdir=/nix/store/3f2sdbc2lsapj5i0qvdd31d0chycc2ya-elfutils-0.190/lib
includedir=/nix/store/k1hyq2bx37083ay5q0ryf7lw90g9z1a7-elfutils-0.190-dev/include

Name: libelf
Description: elfutils libelf library to read and write ELF files
Version: 0.190
URL: http://elfutils.org/

Libs: -L${libdir} -lelf
Cflags: -I${includedir}

Requires.private: zlib libzstd
```
