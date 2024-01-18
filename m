From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd crashes with SIGSYS when using scudo memory allocator
Date: Thu, 18 Jan 2024 13:00:53 +0000
Message-ID: <281771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281771
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
dhcpcd occasionally crashes when the hardened profile is enabled. The backtrace and audit logs suggest that it was killed by SIGSYS because the scudo memory allocator issued a `madvise` syscall, which is disallowed by seccomp.

### Steps To Reproduce
Stopping a Podman container seems to trigger the problem.

### Expected behavior
dhcpcd not getting killed

### Screenshots
```
XXX XX XX:XX:XX HOST kernel: audit: type=1326 audit(XXXXXXXXXXXX): auid=4294967295 uid=XXX gid=XXX ses=4294967295 subj=unconfined pid=182298 comm="dhcpcd" exe="/nix/store/wwvlq12r3g1pb61mxj3fa2b81j3ag1gz-dhcpcd-9.4.1/bin/dhcpcd" sig=31 arch=c000003e syscall=28 compat=0 ip=0x6c3b1101623a code=0x0
XXX XX XX:XX:XX HOST systemd[1]: Started Process Core Dump (PID 183777/UID 0).
XXX XX XX:XX:XX HOST systemd-coredump[183778]: [XXX] Process 182298 (dhcpcd) of user 994 dumped core.

                                               Module libstdc++.so.6 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libclang_rt.scudo-x86_64.so without build-id.
                                               Module dhcpcd without build-id.
                                               Stack trace of thread 182298:
                                               #0  0x00006c3b1101623a _ZN11__sanitizer16internal_madviseEmmi (libclang_rt.scudo-x86_64.so + 0x1623a)
                                               #1  0x00006c3b1100aa88 _ZN11__sanitizer20SizeClassAllocator64IN7__scudo4AP64EE21ReleaseFreeMemoryToOSINS_12MemoryMapperIS3_EEEEvPjmmmPT_m (libclang_rt.scudo-x86_64.so + 0xaa88)
                                               #2  0x00006c3b11006c54 _ZN11__sanitizer20SizeClassAllocator64IN7__scudo4AP64EE17ReturnToAllocatorEPNS_12MemoryMapperIS3_EEPNS_14AllocatorStatsEmPKjm.isra.0 (libclang_rt.scudo-x86_64.so + 0x6c54)
                                               #3  0x00006c3b11006fcf _ZN11__sanitizer30SizeClassAllocator64LocalCacheINS_20SizeClassAllocator64IN7__scudo4AP64EEEE12DrainHalfMaxEPNS5_8PerClassEPS4_m.isra.0 (libclang_rt.scudo-x86_64.so + 0x6fcf)
                                               #4  0x00006c3b1100b492 _ZN11__sanitizer10QuarantineIN7__scudo18QuarantineCallbackEvE9DoRecycleEPNS_15QuarantineCacheIS2_EES2_.isra.0 (libclang_rt.scudo-x86_64.so + 0xb492)
                                               #5  0x00006c3b1100b758 _ZN11__sanitizer10QuarantineIN7__scudo18QuarantineCallbackEvE7RecycleEmS2_ (libclang_rt.scudo-x86_64.so + 0xb758)
                                               #6  0x00006c3b11008a9e _ZN7__scudo15scudoDeallocateEPvmmNS_9AllocTypeE (libclang_rt.scudo-x86_64.so + 0x8a9e)
                                               #7  0x0000000000427296 send_message (dhcpcd + 0x27296)
                                               #8  0x0000000000411172 eloop_start (dhcpcd + 0x11172)
                                               #9  0x000000000040a560 main (dhcpcd + 0xa560)
                                               #10 0x00006c3b10e3ffce __libc_start_call_main (libc.so.6 + 0x27fce)
                                               #11 0x00006c3b10e40089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                                               #12 0x000000000040b575 _start (dhcpcd + 0xb575)
                                               ELF object binary architecture: AMD x86-64
XXX XX XX:XX:XX HOST systemd[1]: dhcpcd.service: Main process exited, code=dumped, status=31/SYS
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72-hardened1, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281771
