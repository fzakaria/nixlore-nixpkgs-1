From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix build
Date: Mon, 30 Dec 2024 11:41:44 +0000
Message-ID: <368477.c2565372303@nixpkgs.nixlore.dev>
In-Reply-To: <368477@nixpkgs.nixlore.dev>
References: <368477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368477#issuecomment-2565372303
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newAM this still fails on `aarch64-darwin`:
```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid.c  -fno-common -DPIC -o .libs/uuid.o
uuid.c:176:25: warning: comparison of function 'uuid_clone' equal to a null pointer is always false [-Wtautological-pointer-compare]
  176 |     if (uuid == NULL || uuid_clone == NULL)
      |                         ^~~~~~~~~~    ~~~~
uuid.c:176:25: note: prefix with the address-of operator to silence this warning
  176 |     if (uuid == NULL || uuid_clone == NULL)
      |                         ^
      |                         &
1 warning generated.
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_md5.c  -fno-common -DPIC -o .libs/uuid_md5.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_sha1.c  -fno-common -DPIC -o .libs/uuid_sha1.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_prng.c  -fno-common -DPIC -o .libs/uuid_prng.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_mac.c  -fno-common -DPIC -o .libs/uuid_mac.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_time.c  -fno-common -DPIC -o .libs/uuid_time.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui64.c  -fno-common -DPIC -o .libs/uuid_ui64.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui128.c  -fno-common -DPIC -o .libs/uuid_ui128.o
libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_str.c  -fno-common -DPIC -o .libs/uuid_str.o
uuid_str.c:699:5: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  699 |     va_copy(ap_tmp, ap);
      |     ^
./config.h:212:23: note: expanded from macro 'va_copy'
  212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
      |                       ^
./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
  217 | #define __VA_COPY_USE __VA_COPY_USE_yes
      |                       ^
uuid_str.c:738:9: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  738 |         va_copy(ap_tmp, ap);
      |         ^
./config.h:212:23: note: expanded from macro 'va_copy'
  212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
      |                       ^
./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
  217 | #define __VA_COPY_USE __VA_COPY_USE_yes
      |                       ^
2 errors generated.
make: *** [Makefile:109: uuid_str.lo] Error 1
```
