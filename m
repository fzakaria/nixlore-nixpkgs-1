From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bind: 9.18.21 -> 9.18.24 #288662
Date: Sat, 17 Feb 2024 15:20:21 +0000
Message-ID: <289554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289554
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build with inputs.nixpkgs.url = "github:nixos/nixpkgs/619cb8eb5337d0c7e870cec92817d761f2355b04"

### Build log
```
building '/nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv'...
error: builder for '/nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv' failed with exit code 2;
       last 10 log lines:
       > ============================================================================
       > make[4]: *** [Makefile:1299: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[3]: *** [Makefile:1407: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[2]: *** [Makefile:1697: check-am] Error 2
       > make[2]: Leaving directory '/build/bind-9.18.24/tests/isc'
       > make[1]: *** [Makefile:518: unit-recursive] Error 1
       > make[1]: Leaving directory '/build/bind-9.18.24/tests'
       > make: *** [Makefile:625: unit-recursive] Error 1
       For full logs, run 'nix log /nix/store/xr2di9nf0n5n09w3x360bhcp7lmjp9yi-bind-9.18.24.drv'.
```
```
netmgr/tcpdns.c:277: REQUIRE(((mgr) != ((void *)0) && ((const isc__magic_t *)(mgr))->magic == ((('N') << 24 | ('E') << 16 | ('T') << 8 | ('M'))))) failed, back trace
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(+0x3cba0)[0x7ffff7f65ba0]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_assertion_failed+0xa)[0x7ffff7f65afa]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_nm_tcpdnsconnect+0x451)[0x7ffff7f5b2d1]
/build/bind-9.18.24/tests/isc/.libs/lt-netmgr_test[0x40a979]
/build/bind-9.18.24/tests/isc/.libs/lt-netmgr_test[0x407e24]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc__trampoline_run+0x15)[0x7ffff7f8cd15]
/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libc.so.6(+0x8b383)[0x7ffff76a2383]
/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/libc.so.6(+0x10e00c)[0x7ffff772500c]
netmgr/tcpdns.c:277: REQUIRE(((mgr) != ((void *)0) && ((const isc__magic_t *)(mgr))->magic == ((('N') << 24 | ('E') << 16 | ('T') << 8 | ('M'))))) failed, back trace
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(+0x3cba0)[0x7ffff7f65ba0]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_assertion_failed+0xa)[0x7ffff7f65afa]
/build/bind-9.18.24/lib/isc/.libs/libisc-9.18.24.so(isc_nm_tcpdnsconnect+0x451)[0x7ffff7f5b2d1]
FAIL netmgr_test (exit status: 134)
```
### Additional context

### Notify maintainers

@risicle @LeSuisse

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
spiage@nixos:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240217.f896ce7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8cnc9205rmc6qxgfr6xxdsv11fn36v65-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289554
