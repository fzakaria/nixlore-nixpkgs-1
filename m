From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Fri, 22 Dec 2023 21:21:04 +0000
Message-ID: <276145.c1868076409@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868076409
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of a Hydra job that is failing because of this issue: https://hydra.nixos.org/build/242943226
Hydra log: https://hydra.nixos.org/build/242943226/nixlog/4

Relevant log excerpt:
```
-- Build files have been written to: /build/ustream-ssl-498f6e2/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/l34lhs5k16k8pydj2rjq70pqxz86kd3f-bash-5.2-p21/bin/bash
[ 25%] Building C object CMakeFiles/ustream-ssl.dir/ustream-io-openssl.c.o
[ 25%] Building C object CMakeFiles/ustream-ssl.dir/ustream-ssl.c.o
In file included from /build/ustream-ssl-498f6e2/ustream-io-openssl.c:24:
/build/ustream-ssl-498f6e2/openssl_bio_compat.h:4:10: fatal error: openssl/opensslv.h: No such file or directory
    4 | #include <openssl/opensslv.h>
      |          ^~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/ustream-ssl.dir/build.make:90: CMakeFiles/ustream-ssl.dir/ustream-io-openssl.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/ustream-ssl-498f6e2/ustream-internal.h:27,
                 from /build/ustream-ssl-498f6e2/ustream-ssl.c:25:
/build/ustream-ssl-498f6e2/ustream-openssl.h:26:10: fatal error: openssl/ssl.h: No such file or directory
   26 | #include <openssl/ssl.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/ustream-ssl.dir/build.make:76: CMakeFiles/ustream-ssl.dir/ustream-ssl.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/ustream-ssl.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
