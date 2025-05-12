From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mips64-embedded.newlib
Date: Mon, 12 May 2025 11:24:44 +0000
Message-ID: <406428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406428
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```
nix-build -A pkgsCross.mips64-embedded.newlib
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
mips64-none-elf-cc -B/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/newlib/ -isystem /private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/newlib/targ-include -isystem /private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/newlib/libc/include -B/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/libgloss/mips -L/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/libgloss/libnosys -L/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/libgloss/mips    -g -O2 -O2 -I. -I../../.././libgloss/mips/.. -I./.. -idirafter ../../.././libgloss/mips/../../include -c -g -O2 ../../.././libgloss/mips/../getpid.c
../../.././libgloss/mips/test.c:1:1: error: return type defaults to 'int' [-Wimplicit-int]
    1 | main()
      | ^~~~
../../.././libgloss/mips/test.c: In function 'main':
../../.././libgloss/mips/test.c:3:3: error: implicit declaration of function 'outbyte' [-Wimplicit-function-declaration]
    3 |   outbyte ('&');
      |   ^~~~~~~
../../.././libgloss/mips/test.c:10:3: error: implicit declaration of function 'print' [-Wimplicit-function-declaration]
   10 |   print ("\r\nDone...");
      |   ^~~~~
../../.././libgloss/mips/test.c:12:3: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
   12 |   return;
      |   ^~~~~~
../../.././libgloss/mips/test.c:1:1: note: declared here
    1 | main()
      | ^~~~
make[4]: *** [Makefile:105: test.o] Fejl 1
make[4]: *** Venter på uafsluttede job....
../../.././libgloss/mips/cma101.c: In function 'lcd_busy':
../../.././libgloss/mips/cma101.c:136:25: error: implicit declaration of function '__cpu_timer_poll' [-Wimplicit-function-declaration]
  136 | #define PCLOCK_WAIT(x)  __cpu_timer_poll((x) * pclock)
      |                         ^~~~~~~~~~~~~~~~
../../.././libgloss/mips/cma101.c:145:3: note: in expansion of macro 'PCLOCK_WAIT'
  145 |   PCLOCK_WAIT(50); /* 50uS delay */
      |   ^~~~~~~~~~~
../../.././libgloss/mips/cma101.c: In function '__sizemem':
../../.././libgloss/mips/cma101.c:209:3: error: implicit declaration of function '__cpu_flush' [-Wimplicit-function-declaration]
  209 |   __cpu_flush();
      |   ^~~~~~~~~~~
../../.././libgloss/mips/syscalls.c: In function 'sbrk':
../../.././libgloss/mips/syscalls.c:30:3: error: implicit declaration of function 'get_mem_info' [-Wimplicit-function-declaration]
   30 |   get_mem_info(&mem);
      |   ^~~~~~~~~~~~
../../.././libgloss/mips/syscalls.c:34:25: warning: comparison between pointer and integer
   34 |   if (((size_t)heap_ptr >= heap_start) && ((size_t)heap_ptr < (heap_start + mem.size))) {
      |                         ^~
../../.././libgloss/mips/syscalls.c:34:61: warning: comparison between pointer and integer
   34 |   if (((size_t)heap_ptr >= heap_start) && ((size_t)heap_ptr < (heap_start + mem.size))) {
      |                                                             ^
../../.././libgloss/mips/syscalls.c:35:11: error: assignment to 'unsigned int' from 'char *' makes integer from pointer without a cast [-Wint-conversion]
   35 |     avail = (heap_start + mem.size) - (size_t)heap_ptr;
      |           ^
make[4]: *** [Makefile:278: cma101.o] Fejl 1
make[4]: *** [Makefile:105: syscalls.o] Fejl 1
make[4]: Forlader katalog "/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/libgloss/mips"
make[3]: *** [Makefile:9835: all-recursive] Fejl 1
make[3]: Forlader katalog "/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/libgloss"
make[2]: *** [Makefile:3158: all] Fejl 2
make[2]: Forlader katalog "/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231/mips64-none-elf/libgloss"
make[1]: *** [Makefile:9528: all-target-libgloss] Fejl 2
make[1]: Forlader katalog "/private/tmp/nix-build-newlib-mips64-none-elf-4.5.0.20241231.drv-0/newlib-4.5.0.20241231"
make: *** [Makefile:879: all] Fejl 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/yhc8a0a2mvbp8fp53l57i3d5cnz735fc-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406428
