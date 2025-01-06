From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pcem
Date: Mon, 06 Jan 2025 16:59:09 +0000
Message-ID: <371493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371493
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pcem` fails to build on master:

```
       > In file included from slirp/debug.c:9:
       > slirp/debug.c: In function 'purgesocks':
       > slirp/slirp.h:70:25: error: implicit declaration of function 'close'; did you mean 'pclose'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >    70 | # define closesocket(s) close(s)
       >       |                         ^~~~~
       > slirp/debug.c:388:9: note: in expansion of macro 'closesocket'
       >   388 |         closesocket(so->s);     //close the socket
       >       |         ^~~~~~~~~~~
       > make[1]: *** [Makefile:5825: slirp/pcem-debug.o] Error 1
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:367: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/v6gnszsxlq1j16hsdlwbsrkpxgn0ha0m-pcem-17.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371493
