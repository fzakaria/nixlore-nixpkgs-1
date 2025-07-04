From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.wasi32.libffi
Date: Fri, 04 Jul 2025 06:15:26 +0000
Message-ID: <422305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422305
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
$ nix build -L -f . pkgsCross.wasi32.libffi
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
libffi-static-wasm32-unknown-wasi> make[3]: Entering directory '/build/libffi-3.4.8/wasm32-unknown-wasi'
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/prep_cif.lo ../src/prep_cif.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/types.lo ../src/types.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/raw_api.lo ../src/raw_api.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/java_raw_api.lo ../src/java_raw_api.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/closures.lo ../src/closures.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/tramp.lo ../src/tramp.c
libffi-static-wasm32-unknown-wasi> /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile wasm32-unknown-wasi-clang -DHAVE_CONF
IG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fexceptions -c -o src/wasm32/ffi.lo ../src/wasm32/ffi.c
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
prep_cif.c -o src/prep_cif.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
raw_api.c -o src/raw_api.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
types.c -o src/types.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
java_raw_api.c -o src/java_raw_api.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
closures.c -o src/closures.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
tramp.c -o src/tramp.o
libffi-static-wasm32-unknown-wasi> libtool: compile:  wasm32-unknown-wasi-clang -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fexceptions -c ../src/
wasm32/ffi.c -o src/wasm32/ffi.o
libffi-static-wasm32-unknown-wasi> ../src/wasm32/ffi.c:33:10: fatal error: 'emscripten/emscripten.h' file not found
libffi-static-wasm32-unknown-wasi>    33 | #include <emscripten/emscripten.h>
libffi-static-wasm32-unknown-wasi>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~
libffi-static-wasm32-unknown-wasi> ../src/java_raw_api.c:328:46: warning: 'ffi_java_raw_size' is deprecated [-Wdeprecated-declarations]
libffi-static-wasm32-unknown-wasi>   328 |   ffi_java_raw *raw = (ffi_java_raw*)alloca (ffi_java_raw_size (cif));
libffi-static-wasm32-unknown-wasi>       |                                              ^
libffi-static-wasm32-unknown-wasi> include/ffi.h:315:56: note: 'ffi_java_raw_size' has been explicitly marked deprecated here
libffi-static-wasm32-unknown-wasi>   315 | size_t ffi_java_raw_size (ffi_cif *cif) __attribute__((deprecated));
libffi-static-wasm32-unknown-wasi>       |                                                        ^
libffi-static-wasm32-unknown-wasi> 1 error generated.
libffi-static-wasm32-unknown-wasi> ../src/java_raw_api.c:331:3: warning: 'ffi_java_ptrarray_to_raw' is deprecated [-Wdeprecated-declarations]
libffi-static-wasm32-unknown-wasi>   331 |   ffi_java_ptrarray_to_raw (cif, avalue, raw);
libffi-static-wasm32-unknown-wasi>       |   ^
libffi-static-wasm32-unknown-wasi> include/ffi.h:311:93: note: 'ffi_java_ptrarray_to_raw' has been explicitly marked deprecated here
libffi-static-wasm32-unknown-wasi>   311 | void ffi_java_ptrarray_to_raw (ffi_cif *cif, void **args, ffi_java_raw *raw) __attribute__((deprecated));
libffi-static-wasm32-unknown-wasi>       |                                                                                             ^
libffi-static-wasm32-unknown-wasi> make[3]: *** [Makefile:1328: src/wasm32/ffi.lo] Error 1
libffi-static-wasm32-unknown-wasi> make[3]: *** Waiting for unfinished jobs....
libffi-static-wasm32-unknown-wasi> 2 warnings generated.
libffi-static-wasm32-unknown-wasi> make[3]: Leaving directory '/build/libffi-3.4.8/wasm32-unknown-wasi'
libffi-static-wasm32-unknown-wasi> make[2]: *** [Makefile:1400: all-recursive] Error 1
libffi-static-wasm32-unknown-wasi> make[2]: Leaving directory '/build/libffi-3.4.8/wasm32-unknown-wasi'
libffi-static-wasm32-unknown-wasi> make[1]: *** [Makefile:628: all] Error 2
libffi-static-wasm32-unknown-wasi> make[1]: Leaving directory '/build/libffi-3.4.8/wasm32-unknown-wasi'
libffi-static-wasm32-unknown-wasi> make: *** [Makefile:597: all-all] Error 2
error: builder for '/nix/store/6ys1h86m4f53wsfmvn1wr2z66zff0366-libffi-static-wasm32-unknown-wasi-3.4.8.drv' failed with exit code 2;
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250702-61c276e
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jade/.config/nix/nix.conf:/home/jade/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4ca3wrvpz10lqk6k0q0alg3rsx4wgywv-lix-2.94.0-dev-pre20250702-61c276e/share`
 - channels(jade): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@matthewbauer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422305
