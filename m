From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Sat, 25 May 2024 12:59:49 +0000
Message-ID: <314404.c2131246509@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2131246509
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks mostly fine but `postgresqlPackages.plv8` fails to build with the latest `v8`. Upgrading `plv8` to the latest version resolves most of the issue except:
```
plv8> Running phase: buildPhase
plv8> build flags: SHELL=/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash USE_SYSTEM_V8=1 SHLIB_LINK=-lv8 V8_OUTDIR=/nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/lib all
plv8> sed -e 's/^#undef PLV8_VERSION/#define PLV8_VERSION "3.2.2"/' plv8_config.h.in > plv8_config.h
plv8> g++ -DJSONB_DIRECT_CONVERSION -Wall -std=c++17 -fno-rtti -O2 -fPIC -Wall -Wno-register -xc++ -I. -I./ -I/nix/store/07s64wxjzk6z1glwxvl3yq81vdn42k40-postgresql-15.7/include/server -I/nix/store/07s64wxjzk6z1glwxvl3yq81vdn42k40-postgresql-15.7/include/internal -I/nix/store/zfi1y943q15js1ysgl4vk6lp2bzrngn2-icu4c-73.2-dev/include -D_GNU_SOURCE -I/nix/store/37979sqc7yw9ps0c4xl9jjkhq0w1hw8b-libxml2-2.12.7-dev/include/libxml2 -I/nix/store/ks2x6si7bkxb6ay1s80ld1s5997qllpa-lz4-1.9.4-dev/include -I/nix/store/9ynakmwsf7nqhlv3phl05yybc5ad754l-zstd-1.5.6-dev/include  -fPIC -c -o plv8.o plv8.cc
plv8> In file included from /nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/include/v8-array-buffer.h:12,
plv8>                  from /nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/include/v8.h:24,
plv8>                  from plv8.h:12,
plv8>                  from plv8.cc:8:
plv8> /nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/include/v8-local-handle.h: In instantiation of 'v8::Local<T>::Local(v8::Local<S>) [with S = v8::Data; T = v8::Value]':
plv8> plv8.h:226:65:   required from here
plv8> /nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/include/v8-local-handle.h:269:42: error: static assertion failed: type check
plv8>   269 |     static_assert(std::is_base_of<T, S>::value, "type check");
plv8>       |                                          ^~~~~
plv8> /nix/store/va71m87nkgc6znlkm2wp7zr0d9h3indd-v8-12.5.227.9/include/v8-local-handle.h:269:42: note: 'std::integral_constant<bool, false>::value' evaluates to false
plv8> make: *** [Makefile:100: plv8.o] Error 1
```
It looks like the latest version they test and build is 11.5 and I see no activity to upgrade to v8 12. I'm going to take a closer look the easiest way to resolve this for us might be to introduce a `v8_11`.
