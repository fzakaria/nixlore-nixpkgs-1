From: "LichHunter" <LichHunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: async-profiler-2.9
Date: Wed, 13 Mar 2024 16:15:19 +0000
Message-ID: <295642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295642
X-GitHub-Login: LichHunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, 
Sorry if I'm missing something, I'm new at this so please say if you need any more info, thanks

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *async-profiler-2.9*

### Build log

```
error: builder for '/nix/store/7qclhjikc339x9798lnqhzv8nmn4w61s-async-profiler-2.9.drv' failed with exit code 2;
       last 10 log lines:
       > mkdir -p build
       > for f in src/*.cpp; do echo '#include "'$f'"'; done |\
       > g++ -O3 -fno-omit-frame-pointer -fvisibility=hidden -Wl,-z,defs -fwhole-program -momit-leaf-frame-pointer -DPROFILER_VERSION=\"2.9\" -I/nix/store/vrkmyfvmlra5qyyfsjx1vvr9rnsg964l-openjdk-21+35/lib/openjdk/include -Isrc/res -Isrc/helper -I/nix/store/vrkmyfvmlra5qyyfsjx1vvr9rnsg964l-openjdk-21+35/lib/openjdk/include/linux -fPIC -shared -o build/libasyncProfiler.so -xc++ - -ldl -lpthread -lrt
       > gcc -O3 -DJATTACH_VERSION=\"2.9-ap\" -o build/jattach src/jattach/*.c
       > g++ -O3 -o build/fdtransfer src/fdtransfer/*.cpp src/jattach/psutil.c
       > mkdir -p build/api
       > /nix/store/vrkmyfvmlra5qyyfsjx1vvr9rnsg964l-openjdk-21+35/lib/openjdk/bin/javac -source 7 -target 7 -Xlint:-options -d build/api src/api/one/profiler/AsyncProfiler.java src/api/one/profiler/AsyncProfilerMXBean.java src/api/one/profiler/Counter.java src/api/one/profiler/Events.java
       > error: Source option 7 is no longer supported. Use 8 or later.
       > error: Target option 7 is no longer supported. Use 8 or later.
       > make: *** [Makefile:143: build/async-profiler.jar] Error 2
       For full logs, run 'nix log /nix/store/7qclhjikc339x9798lnqhzv8nmn4w61s-async-profiler-2.9.drv'.
error: 1 dependencies of derivation '/nix/store/g4zi54f1p78pyl4bq9mnk8wmikggd2kz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/as6k8i1wbiqrz0x9qsf4ymqrvm31xn3a-nixos-system-nixos-24.05.20240312.0ad13a6.drv' failed to build
```

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295642
