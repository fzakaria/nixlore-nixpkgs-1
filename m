From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 18 Jul 2024 16:45:27 +0000
Message-ID: <326637.c2237062940@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2237062940
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `librdf_raptor2` is also affected by the same 25bc618215a72f681678bf58300f72b1a6f920c4 `libxml2: 2.12.7 → 2.13.2` on `staging`:

```
$ nix build --no-link -f. -L librdf_raptor2
...
raptor2-unstable> /build/source/src/raptor_www_libxml.c: In function 'raptor_www_libxml_init':
raptor2-unstable> /build/source/src/raptor_www_libxml.c:43:3: warning: implicit declaration of function 'xmlNanoHTTPInit' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
raptor2-unstable>    43 |   xmlNanoHTTPInit();
raptor2-unstable>       |   ^~~~~~~~~~~~~~~
...
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPScanProxy'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPClose'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPReturnCode'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPRead'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPCleanup'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPMethod'
raptor2-unstable> /nix/store/2qnz8ch0m3vjgjmjy8g66ik1rrm560ki-binutils-2.42/bin/ld: libraptor2.so: undefined reference to `xmlNanoHTTPInit'
raptor2-unstable> collect2: error: ld returned 1 exit status
raptor2-unstable> make[2]: *** [src/CMakeFiles/raptor_uri_test.dir/build.make:100: src/raptor_uri_test] Error 1
```
