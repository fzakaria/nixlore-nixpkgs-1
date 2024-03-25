From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: srtp/libsrtp
Date: Mon, 25 Mar 2024 00:03:22 +0000
Message-ID: <298772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298772
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *srtp* from nixos-unstable

### Build log

```
error: builder for '/nix/store/hyp2x2qba6szl12jp19py740akkcihf9-libsrtp-2.6.0.drv' failed with exit code 1;
       last 25 log lines:
       > [65/67] Linking target test/srtp_driver
       > [66/67] Compiling C object test/test_srtp.p/test_srtp.c.o
       > [67/67] Linking target test/test_srtp
       > Running phase: checkPhase
       > mesonCheckPhase flags: ''
       > 1/9 cipher_driver           OK              0.21s
       > 2/9 kernel_driver           OK              0.17s
       > 3/9 env                     OK              0.16s
       > 4/9 srtp_driver             OK              0.15s
       > 5/9 datatypes_driver        OK              0.23s
       > 6/9 test_srtp               OK              0.12s
       > 7/9 rdbx_driver             OK              1.10s
       > 8/9 replay_driver           OK              6.65s
       > 9/9 roc_driver              TIMEOUT        30.07s   killed by signal 15 SIGTERM
       > >>> UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/source/build/ MALLOC_PERTURB_=217 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 /build/source/build/test/roc_driver -v
       >
       >
       > Ok:                 8
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            1
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
```

### Additional context

This fails reliably (3 out of 3 tries) on my laptop.

### Notify maintainers

@r-burns

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298772
