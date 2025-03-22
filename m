From: "Freewalkr" <Freewalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntopng
Date: Sat, 22 Mar 2025 16:14:34 +0000
Message-ID: <380866.c2745338098@nixpkgs.nixlore.dev>
In-Reply-To: <380866@nixpkgs.nixlore.dev>
References: <380866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380866#issuecomment-2745338098
X-GitHub-Login: Freewalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible with current nixos-unstable:
```
╰$ nix build 'github:nixos/nixpkgs/nixos-unstable#ntopng'
error: builder for '/nix/store/8z0vpcw2vjlcc6cq35kwzbkhbhaglcm7-ntopng-6.2.drv' failed with exit code 2;
       last 25 log lines:
       > /build/source/include/Flow.h:510:39: error: 'const ndpi_protocol' {aka 'const struct ndpi_proto'} has no member named 'master_protocol'
       >   510 |                : ndpiDetectedProtocol.master_protocol;
       >       |                                       ^~~~~~~~~~~~~~~
       > /build/source/include/Flow.h: In member function 'u_int16_t Flow::getSrvDeviceDisallowedProtocol() const':
       > /build/source/include/Flow.h:515:74: error: 'const ndpi_protocol' {aka 'const struct ndpi_proto'} has no member named 'app_protocol'
       >   515 |     return (srv_ps == device_proto_forbidden_app) ? ndpiDetectedProtocol.app_protocol
       >       |                                                                          ^~~~~~~~~~~~
       > /build/source/include/Flow.h:516:39: error: 'const ndpi_protocol' {aka 'const struct ndpi_proto'} has no member named 'master_protocol'
       >   516 |                : ndpiDetectedProtocol.master_protocol;
       >       |                                       ^~~~~~~~~~~~~~~
       > gcc -std=gnu99 -O2 -Wall -Wextra -DLUA_COMPAT_5_3 -DLUA_USE_LINUX    -c -o linit.o linit.c
       > gcc -std=gnu99 -O2 -Wall -Wextra -DLUA_COMPAT_5_3 -DLUA_USE_LINUX    -c -o lua.o lua.c
       > gcc -std=gnu99 -O2 -Wall -Wextra -DLUA_COMPAT_5_3 -DLUA_USE_LINUX    -c -o luac.o luac.c
       > make: *** [Makefile:133: src/AutonomousSystem.o] Error 1
       > make: *** [Makefile:133: src/AutonomousSystemHash.o] Error 1
       > make: *** [Makefile:133: src/Bitmap128.o] Error 1
       > make: *** [Makefile:133: src/Bitmask.o] Error 1
       > ar rcu liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o lauxlib.o lbaselib.o lcorolib.o ldblib.o liolib.o lmathlib.o loadlib.o loslib.o lstrlib.o ltablib.o lutf8lib.o linit.o
       > ar: `u' modifier ignored since `D' is the default (see `U')
       > ranlib liblua.a
       > gcc -std=gnu99 -o lua   lua.o liblua.a -lm -Wl,-E -ldl
       > gcc -std=gnu99 -o luac   luac.o liblua.a -lm -Wl,-E -ldl
       > make[3]: Leaving directory '/build/source/third-party/lua-5.4.6/src'
       > make[2]: Leaving directory '/build/source/third-party/lua-5.4.6/src'
       > make[1]: Leaving directory '/build/source/third-party/lua-5.4.6'
       For full logs, run 'nix log /nix/store/8z0vpcw2vjlcc6cq35kwzbkhbhaglcm7-ntopng-6.2.drv'.
```
