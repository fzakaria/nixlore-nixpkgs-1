From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 14:41:12 +0000
Message-ID: <334216.c2286429771@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2286429771
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the failing file is just not getting the `pkg-config` stuff passed down at all:

```
cd /build/source/build/ykhsmauth && /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/gcc -DDEFAULT_CONNECTOR_URL=\"http://localhost:12345\" -DHAVE_EXPLICIT_BZERO -DOPENSSL_API_COMPAT=0x10000000L -DYKHSMAUTH_ENABLED=\"1\" -D_FORTIFY_SOURCE=2  -flto -Wno-missing-braces -Wno-missing-field-initializers -O3 -DNDEBUG -std=gnu11 -fPIC -DSTATIC -Wall -Wextra -Werror -Wformat -Wformat-nonliteral -Wformat-security -Wshadow -Wcast-qual -Wmissing-prototypes -Wbad-function-cast -pedantic -pedantic-errors -fpie -fpic -O2 -fstack-protector-all -Wno-implicit-fallthrough -MD -MT ykhsmauth/CMakeFiles/ykhsmauth_static.dir/ykhsmauth.c.o -MF CMakeFiles/ykhsmauth_static.dir/ykhsmauth.c.o.d -o CMakeFiles/ykhsmauth_static.dir/ykhsmauth.c.o -c /build/source/ykhsmauth/ykhsmauth.c
```

I suspect this to be an upstream build system bug. They do seem to [set the include path](https://github.com/Yubico/yubihsm-shell/blob/4d6142e919003894b16d278ff52b424882ee5300/ykhsmauth/CMakeLists.txt#L28), though. Maybe our `libpcsclite.pc` is messed up somehow?
