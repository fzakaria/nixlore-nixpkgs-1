From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 20:17:30 +0000
Message-ID: <335342.c2294974130@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2294974130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth

So the perl bindings are missing some header file that meson generates at build time.
I assume, we should also install this into the final package?

```
Found ninja-1.12.1 at /nix/store/g9cv75rk4kam921nybd4s5844ls355rr-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: -j128
[1/9] Copying file lib/Nix/CopyClosure.pm
[2/9] Copying file lib/Nix/Manifest.pm
[3/9] Copying file lib/Nix/Store.pm
[4/9] Copying file lib/Nix/SSH.pm
[5/9] Copying file lib/Nix/Utils.pm
[6/9] Copying file t/init.t
[7/9] Generating lib/Nix/Store.cc with a custom command
[8/9] Compiling C++ object lib/Nix/Store.so.p/meson-generated_.._Store.cc.o
FAILED: lib/Nix/Store.so.p/meson-generated_.._Store.cc.o
g++ -Ilib/Nix/Store.so.p -Ilib/Nix -I../lib/Nix -I/nix/store/bm7ivkyh3cp485d2jp1zx51cq16ym4w2-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi/CORE -I/nix/store/3kq4gkvj3kd07k3dsz5kcxfnfbgz3k9a-bzip2-1.0.8-dev/include -I/nix/store/wsv4nk804b2gwglgzvgwp8h4xqjk23xh-curl-8.9.0-dev/include -I/nix/store/65ds2ahg5jji4znrsy6r2q4k5rbymlqh-libsodium-1.0.20-dev/include -I/nix/store/s06jnalhw1ifp5a5qn7chgj542vlfyjp-nix-2.24.2-dev/include/nix -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wdeprecated-copy -Wdeprecated-declarations -Werror=suggest-override -Werror=unused-result -Wignored-qualifiers -Wno-literal-suffix -Wno-missing-field-initializers -Wno-non-virtual-dtor -Wno-pedantic -Wno-unused-parameter -Wno-unused-variable -Wno-variadic-macros -fPIC -std=c++2a -MD -MQ lib/Nix/Store.so.p/meson-generated_.._Store.cc.o -MF lib/Nix/Store.so.p/meson-generated_.._Store.cc.o.d -o lib/Nix/Store.so.p/meson-generated_.._Store.cc.o -c lib/Nix/Store.cc
../lib/Nix/Store.xs:1:10: fatal error: config-util.hh: No such file or directory
    1 | #include "config-util.hh"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.
```
