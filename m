From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gettext: 0.21.1 -> 0.22.4
Date: Sat, 06 Jan 2024 18:52:30 +0000
Message-ID: <279197.c1879782263@nixpkgs.nixlore.dev>
In-Reply-To: <279197@nixpkgs.nixlore.dev>
References: <279197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279197#issuecomment-1879782263
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure on Linux:

```
msgfmt -o fr.mo ../../../../gcc-13.2.0/libstdc++-v3/po/fr.po
msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
make[4]: *** [Makefile:564: de.mo] Error 1
make[4]: *** Waiting for unfinished jobs....
msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
make[4]: *** [Makefile:564: fr.mo] Error 1
make[4]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/po'
make[3]: *** [Makefile:576: all-recursive] Error 1
make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make[2]: *** [Makefile:501: all] Error 2
make[2]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make[1]: *** [Makefile:11603: all-target-libstdc++-v3] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:1042: all] Error 2
error: builder for '/nix/store/73cfjra6khpbazzgvq1a5f7f1qs7aibv-xgcc-13.2.0.drv' failed with exit code 2;
       last 10 log lines:
       > msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(). This version was built without iconv().
       > make[4]: *** [Makefile:564: fr.mo] Error 1
       > make[4]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/po'
       > make[3]: *** [Makefile:576: all-recursive] Error 1
       > make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
       > make[2]: *** [Makefile:501: all] Error 2
       > make[2]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
       > make[1]: *** [Makefile:11603: all-target-libstdc++-v3] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1042: all] Error 2
       For full logs, run 'nix log /nix/store/73cfjra6khpbazzgvq1a5f7f1qs7aibv-xgcc-13.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/x2i8c0mmcnq7fklnxs0gxy1dli08bd6j-bootstrap-stage2-gcc-wrapper-13.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hmi74vblw28343xhl8cbc8p078fy8p65-bootstrap-stage2-stdenv-linux.drv' failed to build
```
