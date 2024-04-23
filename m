From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.11 -> 0.12
Date: Tue, 23 Apr 2024 12:11:27 +0000
Message-ID: <306077.c2072139196@nixpkgs.nixlore.dev>
In-Reply-To: <306077@nixpkgs.nixlore.dev>
References: <306077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306077#issuecomment-2072139196
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank The build does not succeed, even in a fresh macOS VM:

```
# Enabled sandbox, nix-command and flakes, then relaunched nix-daemon
$ nix build --rebuild github:NixOS/nixpkgs/0c97ced70e0b92d46e5e53e239fec5201f8b0811#zig
error: builder for '/nix/store/93wiqvqj0xm7bw8difdzdixjxb0rx26y-zig-0.11.0.drv' failed with exit code 2;
       last 25 log lines:
       >    t15.f1 = zig_addo_u64(&t15.f0, t3, t2, UINT8_C(64));
       >                          ^~~~~~~
       > /tmp/nix-build-zig-0.11.0.drv-1/source/stage1/zig.h:562:43: note: passing argument to parameter 'res' here
       > static inline bool zig_addo_u64(uint64_t *res, uint64_t lhs, uint64_t rhs, uint8_t bits) {
       >                                           ^
       > /tmp/nix-build-zig-0.11.0.drv-1/source/build/zig2.c:2892813:23: warning: incompatible pointer types passing 'uintptr_t *' (aka 'unsigned long *') to parameter of type 'uint64_t *' (aka 'unsigned long long *') [-Wincompatible-pointer-types]
       >  t1.f1 = zig_subo_u64(&t1.f0, a0, t0, UINT8_C(64));
       >                       ^~~~~~
       > /tmp/nix-build-zig-0.11.0.drv-1/source/stage1/zig.h:670:43: note: passing argument to parameter 'res' here
       > static inline bool zig_subo_u64(uint64_t *res, uint64_t lhs, uint64_t rhs, uint8_t bits) {
       >                                           ^
       > /tmp/nix-build-zig-0.11.0.drv-1/source/build/zig2.c:2892819:23: warning: incompatible pointer types passing 'uintptr_t *' (aka 'unsigned long *') to parameter of type 'uint64_t *' (aka 'unsigned long long *') [-Wincompatible-pointer-types]
       >  t5.f1 = zig_subo_u64(&t5.f0, t4, t0, UINT8_C(64));
       >                       ^~~~~~
       > /tmp/nix-build-zig-0.11.0.drv-1/source/stage1/zig.h:670:43: note: passing argument to parameter 'res' here
       > static inline bool zig_subo_u64(uint64_t *res, uint64_t lhs, uint64_t rhs, uint8_t bits) {
       >                                           ^
       > 44 warnings generated.
       > [ 94%] Linking CXX executable zig2
       > [ 94%] Built target zig2
       > [100%] Building stage3
       > error: unable to create compilation: DarwinSdkNotFound
       > make[2]: *** [CMakeFiles/stage3.dir/build.make:73: stage3/bin/zig] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:196: CMakeFiles/stage3.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/93wiqvqj0xm7bw8difdzdixjxb0rx26y-zig-0.11.0.drv'.
$ nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (1.14 MiB download, 8.59 MiB unpacked):
  /nix/store/bqpqw4d01m24irxbkwy94x9x7nfy6q5y-DarwinTools-1
  /nix/store/sn6b0ydc6y7ixrgaa5gqfkxqlmqipvj6-bash-interactive-5.2p26
  /nix/store/w16qjzzi4jl5cd0iy05c5lf4ffil1282-nix-info
  /nix/store/njnn57q1i3w40av980fnkllkh9bl5q0k-readline-8.2p10
copying path '/nix/store/bqpqw4d01m24irxbkwy94x9x7nfy6q5y-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/njnn57q1i3w40av980fnkllkh9bl5q0k-readline-8.2p10' from 'https://cache.nixos.org'...
copying path '/nix/store/sn6b0ydc6y7ixrgaa5gqfkxqlmqipvj6-bash-interactive-5.2p26' from 'https://cache.nixos.org'...
copying path '/nix/store/w16qjzzi4jl5cd0iy05c5lf4ffil1282-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

My strong suspicion is that it does succeed on older versions of macOS, but I have no way of testing this hypothesis.

However, I agree with your general assessment, this is a version upgrade.

Additionally, I tried to upgrade the versions of all the packages depending on zig_0_11, and most failed to build, so clearly 0.12 is not supported widely yet.

Sooo, I guess we just leave all the zig stuff as is and hope there's no input update until the release that breaks it?
