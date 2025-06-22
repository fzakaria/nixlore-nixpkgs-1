From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 22 Jun 2025 03:18:58 +0000
Message-ID: <415184.c2993905963@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-2993905963
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: Cannot build '/nix/store/1cba3fckayf1gnzrwxm0n4aq70p0kmqr-python3.12-cypari-2.5.5.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/148d6lzr52xnn18hkvqwxdrk3b1dg8ql-python3.12-cypari-2.5.5
>          /nix/store/f1zm2bk5s9hmlaksmas74j7qp2h34lw7-python3.12-cypari-2.5.5-dist
>        Last 25 log lines:
>        > copying cypari/memory.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > copying cypari/py2tests.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > copying cypari/test.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > copying cypari/version.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > copying cypari/py3tests.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > copying cypari/tests.py -> build/lib.linux-aarch64-cpython-312/cypari
>        > running build_ext
>        > Building gmp ...
>        > Extracting gmp source code ...
>        > Configuring gmp with ./configure --build=x86_64-none-none --prefix=/build/source/libcache/gmp --with-pic
>        > checking build system type... x86_64-none-none
>        > checking host system type... x86_64-none-none
>        > checking for a BSD-compatible install... /nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/install -c
>        > checking whether build environment is sane... yes
>        > checking for a thread-safe mkdir -p... /nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/mkdir -p
>        > checking for gawk... gawk
>        > checking whether make sets $(MAKE)... yes
>        > checking whether make supports nested variables... yes
>        > checking whether to enable maintainer-specific portions of Makefiles... no
>        > checking ABI=64
>        > checking compiler gcc -O2 -pedantic -fomit-frame-pointer -m64 ... no
>        > configure: error: could not find a working compiler, see config.log for details
>        > ***Failed to build PARI library***
>        >
>        > ERROR Backend subprocess exited when trying to invoke build_wheel
>        For full logs, run:
>          nix log /nix/store/1cba3fckayf1gnzrwxm0n4aq70p0kmqr-python3.12-cypari-2.5.5.drv
> ```

Ok, it looks like the source of the bug is [here](https://github.com/3-manifolds/CyPari/blob/ce276d7f2ac4cba767ae28389a5eaf11fdbd8c62/build_pari.sh#L80). The script will need to be patched.
