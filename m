From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Wed, 22 Jan 2025 22:11:29 +0000
Message-ID: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I've been trying to get kampka's [nix-flake-crowdsec](https://codeberg.org/kampka/nix-flake-crowdsec) module working on a Raspberry Pi running NixOS. This requires recompiling the `crowdsec` package from scratch since it has an overlay that changes the derivation outputs. Compilation appears to work fine, but when it reaches the checkPhase (which is unmodified by the module), the build crashes without explanation:

On running `nixos-rebuild switch`:
<pre>building the system configuration...
error: builder for '/nix/store/rz0icq5lh0nkqvb4dm21fhybkf2jh3pf-crowdsec-1.6.4.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zl997y9yba1fnb3rlc8b5fkjc8xmgrdw-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/crowdsec
       > Building subPackage ./cmd/crowdsec-cli
       > buildPhase completed in 6 minutes 19 seconds
       > Running phase: checkPhase
       For full logs, run 'nix log /nix/store/rz0icq5lh0nkqvb4dm21fhybkf2jh3pf-crowdsec-1.6.4.drv'.
error: 1 dependencies of derivation '/nix/store/kydwbnj10c7pmr8q609x8brpck40cd99-cscli.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4pp0v1n905s3sh27g56fvxdb9ih64rvn-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4i6sfgwc5rqs8wwpwdh5nyp083va4dpy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77m3dna1g505xjpprjn803x2bpyf7269-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3nk68w23q5k2wqd1pqh39z25z7bn20fh-nixos-system-interloper-25.05.20250116.5df4362.drv' failed to build</pre>

checkPhase just does a simple version test on the compiled `cscli` program. This clearly fails, but without any output.

I then tried running the unmodified version of `cscli` from the cache (v1.6.4, nixpkgs unstable), and received the following:

On running `cscli` with the crowdsec package installed:
<pre>SIGILL: illegal instruction
PC=0x7e3b5ee1f4 m=0 sigcode=1
instruction bytes: 0xa 0xfd 0xeb 0x88 0xe8 0x3 0xb 0x2a 0xea 0x3 0x1f 0x32 0x1f 0x1 0xa 0x6b

goroutine 1 gp=0x40000021c0 m=0 mp=0x3870060 [running, locked to thread]:
runtime: g 1 gp=0x40000021c0: unknown pc 0x7e3b5ee1f4
stack: frame={sp:0x4001004fa0, fp:0x0} stack=[0x4001b94000,0x4001bb4000)

runtime: g 1 gp=0x40000021c0: unknown pc 0x7e3b5ee1f4
stack: frame={sp:0x4001004fa0, fp:0x0} stack=[0x4001b94000,0x4001bb4000)

goroutine 2 gp=0x4000002c40 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
    runtime/proc.go:424 +0xc8 fp=0x4000084f90 sp=0x4000084f70 pc=0x4780c8
runtime.goparkunlock(...)
	runtime/proc.go:430
runtime.forcegchelper()
	runtime/proc.go:337 +0xb8 fp=0x4000084fd0 sp=0x4000084f90 pc=0x440678
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x4000084fd0 sp=0x4000084fd0 pc=0x4809e4
created by runtime.init.7 in goroutine 1
	runtime/proc.go:325 +0x24

goroutine 18 gp=0x4000104380 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000080760 sp=0x4000080740 pc=0x4780c8
runtime.goparkunlock(...)
	runtime/proc.go:430
runtime.bgsweep(0x4000112000)
	runtime/mgcsweep.go:317 +0x108 fp=0x40000807b0 sp=0x4000080760 pc=0x427d18
runtime.gcenable.gowrap1()
	runtime/mgc.go:204 +0x28 fp=0x40000807d0 sp=0x40000807b0 pc=0x41bc28
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x40000807d0 sp=0x40000807d0 pc=0x4809e4
created by runtime.gcenable in goroutine 1
	runtime/mgc.go:204 +0x6c

goroutine 19 gp=0x4000104540 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0x24c2248?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000080f60 sp=0x4000080f40 pc=0x4780c8
runtime.goparkunlock(...)
	runtime/proc.go:430
runtime.(*scavengerState).park(0x386dfc0)
	runtime/mgcscavenge.go:425 +0x5c fp=0x4000080f90 sp=0x4000080f60 pc=0x4256cc
runtime.bgscavenge(0x4000112000)
	runtime/mgcscavenge.go:658 +0xac fp=0x4000080fb0 sp=0x4000080f90 pc=0x425c5c
runtime.gcenable.gowrap2()
	runtime/mgc.go:205 +0x28 fp=0x4000080fd0 sp=0x4000080fb0 pc=0x41bbc8
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x4000080fd0 sp=0x4000080fd0 pc=0x4809e4
created by runtime.gcenable in goroutine 1
	runtime/mgc.go:205 +0xac

goroutine 34 gp=0x4000186380 m=nil [finalizer wait]:
runtime.gopark(0x40000845b8?, 0x60?, 0x8?, 0xfa?, 0xe?)
	runtime/proc.go:424 +0xc8 fp=0x4000084580 sp=0x4000084560 pc=0x4780c8
runtime.runfinq()
	runtime/mfinal.go:193 +0x108 fp=0x40000847d0 sp=0x4000084580 pc=0x41ad28
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x40000847d0 sp=0x40000847d0 pc=0x4809e4
created by runtime.createfing in goroutine 1
	runtime/mfinal.go:163 +0x80

goroutine 20 gp=0x4000104700 m=nil [GC worker (idle)]:
runtime.gopark(0x6394c4029f?, 0x4000048160?, 0x1a?, 0xa?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000081710 sp=0x40000816f0 pc=0x4780c8
runtime.gcBgMarkWorker(0x40004e2000)
	runtime/mgc.go:1412 +0xdc fp=0x40000817b0 sp=0x4000081710 pc=0x41dfbc
runtime.gcBgMarkStartWorkers.gowrap1()
	runtime/mgc.go:1328 +0x28 fp=0x40000817d0 sp=0x40000817b0 pc=0x41dea8
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x40000817d0 sp=0x40000817d0 pc=0x4809e4
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1328 +0x140

goroutine 3 gp=0x4000003500 m=nil [GC worker (idle)]:
runtime.gopark(0x6394b98da4?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000090f10 sp=0x4000090ef0 pc=0x4780c8
runtime.gcBgMarkWorker(0x40004e2000)
	runtime/mgc.go:1412 +0xdc fp=0x4000090fb0 sp=0x4000090f10 pc=0x41dfbc
runtime.gcBgMarkStartWorkers.gowrap1()
	runtime/mgc.go:1328 +0x28 fp=0x4000090fd0 sp=0x4000090fb0 pc=0x41dea8
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x4000090fd0 sp=0x4000090fd0 pc=0x4809e4
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1328 +0x140

goroutine 35 gp=0x40002f01c0 m=nil [GC worker (idle)]:
runtime.gopark(0x6394bc9ff2?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000338710 sp=0x40003386f0 pc=0x4780c8
runtime.gcBgMarkWorker(0x40004e2000)
	runtime/mgc.go:1412 +0xdc fp=0x40003387b0 sp=0x4000338710 pc=0x41dfbc
runtime.gcBgMarkStartWorkers.gowrap1()
	runtime/mgc.go:1328 +0x28 fp=0x40003387d0 sp=0x40003387b0 pc=0x41dea8
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x40003387d0 sp=0x40003387d0 pc=0x4809e4
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1328 +0x140

goroutine 21 gp=0x40001048c0 m=nil [GC worker (idle)]:
runtime.gopark(0x6394c40935?, 0x4000048180?, 0x1a?, 0xa?, 0x0?)
	runtime/proc.go:424 +0xc8 fp=0x4000081f10 sp=0x4000081ef0 pc=0x4780c8
runtime.gcBgMarkWorker(0x40004e2000)
	runtime/mgc.go:1412 +0xdc fp=0x4000081fb0 sp=0x4000081f10 pc=0x41dfbc
runtime.gcBgMarkStartWorkers.gowrap1()
	runtime/mgc.go:1328 +0x28 fp=0x4000081fd0 sp=0x4000081fb0 pc=0x41dea8
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x4000081fd0 sp=0x4000081fd0 pc=0x4809e4
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1328 +0x140

goroutine 4 gp=0x4000003dc0 m=nil [chan receive]:
runtime.gopark(0x4000086748?, 0x56505c?, 0xa0?, 0x14?, 0x2518a40?)
	runtime/proc.go:424 +0xc8 fp=0x40000866f0 sp=0x40000866d0 pc=0x4780c8
runtime.chanrecv(0x4000050770, 0x0, 0x1)
	runtime/chan.go:639 +0x414 fp=0x4000086770 sp=0x40000866f0 pc=0x40b314
runtime.chanrecv1(0x0?, 0x0?)
	runtime/chan.go:489 +0x14 fp=0x40000867a0 sp=0x4000086770 pc=0x40aec4
runtime.unique_runtime_registerUniqueMapCleanup.func1(...)
	runtime/mgc.go:1781
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
	runtime/mgc.go:1784 +0x3c fp=0x40000867d0 sp=0x40000867a0 pc=0x41ed4c
runtime.goexit({})
	runtime/asm_arm64.s:1223 +0x4 fp=0x40000867d0 sp=0x40000867d0 pc=0x4809e4
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
	runtime/mgc.go:1779 +0xa0

r0      0x4000532068
r1      0x40001b3050
r2      0x4000532068
r3      0x40001b3050
r4      0x0
r5      0x4001004ff0
r6      0x4000532008
r7      0x4000532068
r8      0x7e3c010950
r9      0x7e3c000000
r10     0x1
r11     0x0
r12     0x0
r13     0x2800
r14     0x10c74cc
r15     0x10daf04
r16     0x4001b943a0
r17     0x4001bb2e20
r18     0x0
r19     0x0
r20     0x4000532068
r21     0x7ffc9cd390
r22     0x40001b0020
r23     0x24cf5e0
r24     0x7e3b5ee110
r25     0x2155018
r26     0x4001004ff0
r27     0x30
r28     0x40000021c0
r29     0x4001bb2d58
lr      0x7fa2ba201c
sp      0x4001004fa0
pc      0x7e3b5ee1f4
fault   0x0</pre>

The same also occurs when running the `crowdsec` program.

I can only assume this is the same issue my locally compiled version is running into during its checkPhase. Regardless, the presence of a broken version in the cache is likely a bigger problem, and resolving it hopefully fixes whatever issue I'm having.

### Steps to reproduce

1. Install crowdsec v1.6.4 (nixpkgs unstable) from the cache on an aarch64-linux device.
2. Run `cscli`.

### Expected behaviour

`cscli` is supposed to display its help text.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixos-25.05beta724962.d70bd19e0a38"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@06kellyjac
@urandom2
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375943
