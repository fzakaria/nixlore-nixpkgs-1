From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dragmap: init at 1.3.0
Date: Mon, 29 Apr 2024 10:24:54 +0000
Message-ID: <307720.c2082369587@nixpkgs.nixlore.dev>
In-Reply-To: <307720@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720#issuecomment-2082369587
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it builds and run fine locally, `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` gives the following error 

```
98f0840b012d9975a687e5fc9fb179c57ee57/build.nix
[1/0/2 built, 48 copied (500.2/500.4 MiB), 86.3 MiB DL] building DRAGMAP-1.3.0 (buildPhase): making /build/source/builerror: builder for '/nix/store/r76fl0lbhhml92795igb9nxgbyv0yqcx-DRAGMAP-1.3.0.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /nix/store/nn152mgpdfcw92b3b03g9kmnlpd9jris-gcc-13.2.0/include/c++/13.2.0/string:54,
       >                  from include/boost/algorithm/string/std/string_traits.hpp:15,
       >                  from include/boost/algorithm/string/std_containers_traits.hpp:19,
       >                  from include/boost/algorithm/string.hpp:18,
       >                  from /build/source/stubs/dragen/src/host/infra/linux/infra_linux_utils.cpp:23:
       > /nix/store/ij144ma6vs8acil8r9hgr8xkb1dp9azg-glibc-2.39-5-dev/include/stdio.h:897:12: note: in a call to function 'int pclose(FILE*)' declared 'nonnull'
       >   897 | extern int pclose (FILE *__stream) __nonnull ((1));
       >       |            ^~~~~~
       > cc1plus: all warnings being treated as errors
       > make: *** [/build/source/make/dragen_stub_lib.mk:36: /build/source/build/release/stub_host/infra/linux/infra_linux_utils.o] Error 1
```
