From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Wed, 25 Dec 2024 22:35:30 +0000
Message-ID: <365718.c2562014114@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2562014114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `__darwinAllowLocalNetworking = true`, but darwin now fails with:
```
Running phase: unpackPhase
unpacking source archive /nix/store/41dhijnzvqnf5x5v5qx8wbx4h221gkrv-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
fatal: not a git repository (or any of the parent directories): .git
GOARCH=arm64 go build -buildmode=pie "-ldflags=-w -s \"-X=github.com/ollama/ollama/version.Version=\"  " -trimpath  -o ollama .
Building subPackage .
Building subPackage ./api
Building subPackage ./app
Building subPackage ./app/assets
Building subPackage ./app/lifecycle
Building subPackage ./app/store
Building subPackage ./app/tray
Building subPackage ./app/tray/commontray
Building subPackage ./app/tray/wintray
package github.com/ollama/ollama/app/tray/wintray: build constraints exclude all Go files in /private/tmp/nix-build-ollama-0.5.4.drv-0/source/app/tray/wintray
Building subPackage ./auth
Building subPackage ./cmd
Building subPackage ./cmd/runner
Building subPackage ./convert
Building subPackage ./convert/sentencepiece
Building subPackage ./discover
Building subPackage ./envconfig
Building subPackage ./format
Building subPackage ./integration
package github.com/ollama/ollama/integration: build constraints exclude all Go files in /private/tmp/nix-build-ollama-0.5.4.drv-0/source/integration
Building subPackage ./llama
Building subPackage ./llama/runner
Building subPackage ./llm
Building subPackage ./model/imageproc
Building subPackage ./model/mllama
Building subPackage ./model/pixtral
Building subPackage ./model/qwen2vl
Building subPackage ./openai
Building subPackage ./parser
Building subPackage ./progress
Building subPackage ./readline
Building subPackage ./runners
Building subPackage ./server
Building subPackage ./template
Building subPackage ./types/errtypes
Building subPackage ./types/model
Building subPackage ./util/bufioutil
Building subPackage ./version
buildPhase completed in 49 seconds
Running phase: checkPhase
ok      github.com/ollama/ollama/api    0.167s
ok      github.com/ollama/ollama/app/lifecycle  0.171s
ok      github.com/ollama/ollama/cmd    0.297s
ok      github.com/ollama/ollama/convert        0.278s
SIGTRAP: trace trap
PC=0x1a04dced8 m=0 sigcode=0
signal arrived during cgo execution

goroutine 36 gp=0x14000186a80 m=0 mp=0x102694300 [syscall]:
runtime.cgocall(0x10246d474, 0x14000076e08)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/cgocall.go:167 +0x44 fp=0x14000076dd0 sp=0x14000076d90 pc=0x1023316b4
github.com/ollama/ollama/discover._Cfunc_getRecommendedMaxVRAM()
        _cgo_gotypes.go:78 +0x34 fp=0x14000076e00 sp=0x14000076dd0 pc=0x10246d144
github.com/ollama/ollama/discover.GetGPUInfo()
        /private/tmp/nix-build-ollama-0.5.4.drv-0/source/discover/gpu_darwin.go:40 +0x68 fp=0x14000076ef0 sp=0x14000076e00 pc=0x10246d1c8
github.com/ollama/ollama/discover.TestBasicGetGPUInfo(0x140001ac820)
        /private/tmp/nix-build-ollama-0.5.4.drv-0/source/discover/gpu_test.go:12 +0x20 fp=0x14000076f60 sp=0x14000076ef0 pc=0x10246c7a0
testing.tRunner(0x140001ac820, 0x102532800)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1690 +0xe4 fp=0x14000076fb0 sp=0x14000076f60 pc=0x1023abb34
testing.(*T).Run.gowrap1()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1743 +0x2c fp=0x14000076fd0 sp=0x14000076fb0 pc=0x1023ac97c
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000076fd0 sp=0x14000076fd0 pc=0x10233f6c4
created by testing.(*T).Run in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1743 +0x314

goroutine 1 gp=0x140000021c0 m=nil [chan receive]:
runtime.gopark(0x140001f39d8?, 0x10?, 0xa8?, 0x7c?, 0x18?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x140001f39a0 sp=0x140001f3980 pc=0x102337498
runtime.chanrecv(0x14000182690, 0x140001f3a9f, 0x1)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:639 +0x414 fp=0x140001f3a20 sp=0x140001f39a0 pc=0x1022cd654
runtime.chanrecv1(0x1026932c0?, 0x1024ea880?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:489 +0x14 fp=0x140001f3a50 sp=0x140001f3a20 pc=0x1022cd234
testing.(*T).Run(0x140001ac680, {0x102472914?, 0x140001f3b48?}, 0x102532800)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1751 +0x328 fp=0x140001f3b10 sp=0x140001f3a50 pc=0x1023ac848
testing.runTests.func1(0x140001ac680)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:2168 +0x40 fp=0x140001f3b50 sp=0x140001f3b10 pc=0x1023ae850
testing.tRunner(0x140001ac680, 0x140001f3c68)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:1690 +0xe4 fp=0x140001f3ba0 sp=0x140001f3b50 pc=0x1023abb34
testing.runTests(0x140001b62a0, {0x10268c7a0, 0x3, 0x3}, {0x2100000000000000?, 0x212d5a5b7a134476?, 0x1026937c0?})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:2166 +0x3ac fp=0x140001f3c90 sp=0x140001f3ba0 pc=0x1023ae74c
testing.(*M).Run(0x1400019ed20)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/testing/testing.go:2034 +0x588 fp=0x140001f3ec0 sp=0x140001f3c90 pc=0x1023ad498
main.main()
        _testmain.go:49 +0x90 fp=0x140001f3f40 sp=0x140001f3ec0 pc=0x10246d3c0
runtime.main()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:272 +0x288 fp=0x140001f3fd0 sp=0x140001f3f40 pc=0x102300a68
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140001f3fd0 sp=0x140001f3fd0 pc=0x10233f6c4

goroutine 18 gp=0x14000102380 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x14000064790 sp=0x14000064770 pc=0x102337498
runtime.goparkunlock(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:430
runtime.forcegchelper()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:337 +0xb8 fp=0x140000647d0 sp=0x14000064790 pc=0x102300dc8
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140000647d0 sp=0x140000647d0 pc=0x10233f6c4
created by runtime.init.7 in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:325 +0x24

goroutine 19 gp=0x14000102540 m=nil [GC sweep wait]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x14000064f60 sp=0x14000064f40 pc=0x102337498
runtime.goparkunlock(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:430
runtime.bgsweep(0x14000112000)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgcsweep.go:277 +0xa0 fp=0x14000064fb0 sp=0x14000064f60 pc=0x1022e9310
runtime.gcenable.gowrap1()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:204 +0x28 fp=0x14000064fd0 sp=0x14000064fb0 pc=0x1022dd268
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000064fd0 sp=0x14000064fd0 pc=0x10233f6c4
created by runtime.gcenable in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:204 +0x6c

goroutine 20 gp=0x14000102700 m=nil [GC scavenge wait]:
runtime.gopark(0x14000112000?, 0x1024cfee8?, 0x1?, 0x0?, 0x14000102700?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x14000065760 sp=0x14000065740 pc=0x102337498
runtime.goparkunlock(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:430
runtime.(*scavengerState).park(0x102693840)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgcscavenge.go:425 +0x5c fp=0x14000065790 sp=0x14000065760 pc=0x1022e6d0c
runtime.bgscavenge(0x14000112000)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgcscavenge.go:653 +0x44 fp=0x140000657b0 sp=0x14000065790 pc=0x1022e7254
runtime.gcenable.gowrap2()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:205 +0x28 fp=0x140000657d0 sp=0x140000657b0 pc=0x1022dd208
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140000657d0 sp=0x140000657d0 pc=0x10233f6c4
created by runtime.gcenable in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:205 +0xac

goroutine 34 gp=0x14000186380 m=nil [finalizer wait]:
runtime.gopark(0x0?, 0x102311c28?, 0xc8?, 0x85?, 0x10230b208?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x14000068580 sp=0x14000068560 pc=0x102337498
runtime.runfinq()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mfinal.go:193 +0x108 fp=0x140000687d0 sp=0x14000068580 pc=0x1022dc368
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140000687d0 sp=0x140000687d0 pc=0x10233f6c4
created by runtime.createfing in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mfinal.go:163 +0x80

goroutine 35 gp=0x140001868c0 m=nil [chan receive]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x140002046f0 sp=0x140002046d0 pc=0x102337498
runtime.chanrecv(0x14000182460, 0x0, 0x1)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:639 +0x414 fp=0x14000204770 sp=0x140002046f0 pc=0x1022cd654
runtime.chanrecv1(0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:489 +0x14 fp=0x140002047a0 sp=0x14000204770 pc=0x1022cd234
runtime.unique_runtime_registerUniqueMapCleanup.func1(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1781
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1784 +0x3c fp=0x140002047d0 sp=0x140002047a0 pc=0x1022e038c
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140002047d0 sp=0x140002047d0 pc=0x10233f6c4
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1779 +0xa0

r0      0x0
r1      0x0
r2      0x1ab22d27c
r3      0x10
r4      0x20772c3b0
r5      0x10
r6      0x4000100
r7      0x0
r8      0x1a0690f0d
r9      0x20a004000
r10     0xffbffe0000000000
r11     0x1ffe2000000000
r12     0x6000031a80b8
r13     0x60002000000102
r14     0x100000209b801a1
r15     0x209b801a0
r16     0x1a02fd9e8
r17     0x212193550
r18     0x0
r19     0x0
r20     0x0
r21     0x3
r22     0x13
r23     0x3cb9d69707
r24     0x8e41dc0be9fcd734
r25     0xbe71521dac
r26     0x102532800
r27     0x820
r28     0x102693a60
r29     0x16db386b0
lr      0x1a02fda6c
sp      0x16db386a0
pc      0x1a04dced8
fault   0x1a04dced8
FAIL    github.com/ollama/ollama/discover       0.176s
FAIL

```
