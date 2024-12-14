From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 19:43:56 +0000
Message-ID: <365111.rc1885368662@nixpkgs.nixlore.dev>
In-Reply-To: <365111.rc1885009951@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.rc1885009951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885368662
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pypaInstallHook
> +    setuptoolsBuildHook
> +  ];
> +
> +  buildInputs = [ pkgs.zstd ];

For some inexplicable reason, changing that to just zstd, and adding zstd to the function arguments causes the build to fail:

```
error: builder for '/nix/store/5vk91c1mq8bjis412imigm9zaap3qach-python3.12-pyzstd-0.16.2.drv' failed with exit code 1;
       last 25 log lines:
       > running build_ext
       > +--------------------------------------------+
       > |             Pyzstd build config            |
       > +-------------------------+------------------+
       > | Pyzstd version          | 0.16.2           |
       > +-------------------------+------------------+
       > | Implementation          | C                |
       > +-------------------------+------------------+
       > | Link to zstd library    | Dynamically link |
       > +-------------------------+------------------+
       > | Enable AVX2/BMI2        | False            |
       > +-------------------------+------------------+
       > | Debug build             | False            |
       > +-------------------------+------------------+
       > | Warning as error        | False            |
       > +-------------------------+------------------+
       > building 'pyzstd.c._zstd' extension
       > creating build/temp.linux-x86_64-cpython-312/src/bin_ext
       > gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/sbc37bmgpzr7wvlbm9lgf4y6q6dyz40q-libxcrypt-4.4.36/include -fPIC -I/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/include/python3.12 -c src/bin_ext/pyzstd.c -o build/temp.linux-x86_64-cpython-312/src/bin_ext/pyzstd.o -g0 -flto
       > In file included from src/bin_ext/pyzstd.c:1:
       > src/bin_ext/pyzstd.h:12:10: fatal error: zstd.h: No such file or directory
       >    12 | #include "zstd.h"
       >       |          ^~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc' failed with exit code 1
       For full logs, run 'nix log /nix/store/5vk91c1mq8bjis412imigm9zaap3qach-python3.12-pyzstd-0.16.2.drv'.
```
