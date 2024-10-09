From: "danirukun" <danirukun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: buf
Date: Wed, 09 Oct 2024 13:01:32 +0000
Message-ID: <347479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347479
X-GitHub-Login: danirukun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `buf`

### Build log
```
buildPhase completed in 1 minutes 5 seconds
Running phase: checkPhase
ok      github.com/bufbuild/buf/private/buf/bufapp      0.199s
ok      github.com/bufbuild/buf/private/buf/bufcli      0.253s
ok      github.com/bufbuild/buf/private/buf/bufconvert  0.232s
ok      github.com/bufbuild/buf/private/buf/bufcurl     0.243s
ok      github.com/bufbuild/buf/private/buf/buffetch    0.246s
ok      github.com/bufbuild/buf/private/buf/buffetch/internal   0.221s
ok      github.com/bufbuild/buf/private/buf/bufformat   0.246s
ok      github.com/bufbuild/buf/private/buf/bufgen      0.241s
ok      github.com/bufbuild/buf/private/buf/bufprotoc   0.206s
ok      github.com/bufbuild/buf/private/buf/bufprotopluginexec  0.225s
ok      github.com/bufbuild/buf/private/buf/bufstudioagent      0.304s
ok      github.com/bufbuild/buf/private/buf/bufworkspace        0.243s
ok      github.com/bufbuild/buf/private/buf/cmd/buf     4.803s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/alpha/protoc        0.794s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/convert     0.422s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/generate    5.986s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/workspacetests/other/proto/workspacetest    0.789s
ok      github.com/bufbuild/buf/private/buf/cmd/protoc-gen-buf-lint     0.387s
ok      github.com/bufbuild/buf/private/bufpkg/bufanalysis/bufanalysistesting   0.193s
ok      github.com/bufbuild/buf/private/bufpkg/bufcas   0.214s
unexpected fault address 0x13532f7f5
fatal error: fault
[signal SIGBUS: bus error code=0x1 addr=0x13532f7f5 pc=0x13532f7f5]

goroutine 146 gp=0x14000394380 m=13 mp=0x14000580908 [running]:
runtime.throw({0x10333f50c?, 0x0?})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/panic.go:1023 +0x40 fp=0x14010aa7d30 sp=0x14010aa7d00 pc=0x102c35590
runtime.sigpanic()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/signal_unix.go:878 +0x178 fp=0x14010aa7d90 sp=0x14010aa7d30 pc=0x102c4f5e8
runtime: g 146: unexpected return pc for runtime.sigpanic called from 0x13532f7f5
stack: frame={sp:0x14010aa7d30, fp:0x14010aa7d90} stack=[0x1400c006000,0x1400c00e000)

created by testing.(*T).Run in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1742 +0x318

goroutine 1 gp=0x140000021c0 m=nil [chan receive]:
runtime.gopark(0x14000116000?, 0x6?, 0x38?, 0xf9?, 0x102c02818?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x1400053f8f0 sp=0x1400053f8d0 pc=0x102c38328
runtime.chanrecv(0x14000057b90, 0x0, 0x1)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/chan.go:583 +0x404 fp=0x1400053f970 sp=0x1400053f8f0 pc=0x102c02d34
runtime.chanrecv1(0x14000180ba0?, 0x103567640?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/chan.go:442 +0x14 fp=0x1400053f9a0 sp=0x1400053f970 pc=0x102c02924
testing.tRunner.func1()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1650 +0x43c fp=0x1400053fb40 sp=0x1400053f9a0 pc=0x102d0336c
testing.tRunner(0x14000354000, 0x140002efc58)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1695 +0x128 fp=0x1400053fb90 sp=0x1400053fb40 pc=0x102d02ea8
testing.runTests(0x140001a7698, {0x103cbe500, 0x75, 0x75}, {0x140002efd18?, 0x102ce83a0?, 0x103cc6980?})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:2159 +0x3b0 fp=0x1400053fc80 sp=0x1400053fb90 pc=0x102d058b0
testing.(*M).Run(0x140001a3b80)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:2027 +0x5a4 fp=0x1400053feb0 sp=0x1400053fc80 pc=0x102d045e4
main.main()
        _testmain.go:281 +0x16c fp=0x1400053ff40 sp=0x1400053feb0 pc=0x10333dcbc
runtime.main()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:271 +0x28c fp=0x1400053ffd0 sp=0x1400053ff40 pc=0x102c37ecc
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x1400053ffd0 sp=0x1400053ffd0 pc=0x102c710b4

goroutine 2 gp=0x14000002c40 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000084f90 sp=0x14000084f70 pc=0x102c38328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.forcegchelper()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:326 +0xb8 fp=0x14000084fd0 sp=0x14000084f90 pc=0x102c38188
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000084fd0 sp=0x14000084fd0 pc=0x102c710b4
created by runtime.init.6 in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:314 +0x24

goroutine 18 gp=0x14000104380 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000080760 sp=0x14000080740 pc=0x102c38328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.bgsweep(0x14000110000)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcsweep.go:318 +0x108 fp=0x140000807b0 sp=0x14000080760 pc=0x102c228f8
runtime.gcenable.gowrap1()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:203 +0x28 fp=0x140000807d0 sp=0x140000807b0 pc=0x102c16a88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140000807d0 sp=0x140000807d0 pc=0x102c710b4
created by runtime.gcenable in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:203 +0x6c

goroutine 19 gp=0x14000104540 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0x16beb28?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000080f60 sp=0x14000080f40 pc=0x102c38328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.(*scavengerState).park(0x103cc6d60)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcscavenge.go:425 +0x5c fp=0x14000080f90 sp=0x14000080f60 pc=0x102c2026c
runtime.bgscavenge(0x14000110000)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcscavenge.go:658 +0xac fp=0x14000080fb0 sp=0x14000080f90 pc=0x102c2082c
runtime.gcenable.gowrap2()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:204 +0x28 fp=0x14000080fd0 sp=0x14000080fb0 pc=0x102c16a28
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000080fd0 sp=0x14000080fd0 pc=0x102c710b4
created by runtime.gcenable in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:204 +0xac

goroutine 34 gp=0x14000186380 m=nil [finalizer wait]:
runtime.gopark(0x0?, 0x1036d3b58?, 0x40?, 0x98?, 0x1000000010?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14005832d80 sp=0x14005832d60 pc=0x102c38328
runtime.runfinq()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mfinal.go:194 +0x108 fp=0x14005832fd0 sp=0x14005832d80 pc=0x102c15b58
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14005832fd0 sp=0x14005832fd0 pc=0x102c710b4
created by runtime.createfing in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mfinal.go:164 +0x80

goroutine 162 gp=0x14000584380 m=nil [GC worker (idle)]:
runtime.gopark(0x103d2f7a0?, 0x1?, 0x9f?, 0xed?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005cc730 sp=0x140005cc710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005cc7d0 sp=0x140005cc730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005cc7d0 sp=0x140005cc7d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 69 gp=0x1400013a540 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb5945f98?, 0x3?, 0xcb?, 0xf5?, 0x102d02e28?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x1400040bf30 sp=0x1400040bf10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x1400040bfd0 sp=0x1400040bf30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x1400040bfd0 sp=0x1400040bfd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 70 gp=0x1400013a700 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb57ffbb5?, 0x3?, 0x79?, 0xc3?, 0x102d02e28?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140000dff30 sp=0x140000dff10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140000dffd0 sp=0x140000dff30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140000dffd0 sp=0x140000dffd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 163 gp=0x140005848c0 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb5997a3c?, 0x3?, 0xa1?, 0x6e?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005ccf30 sp=0x140005ccf10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005ccfd0 sp=0x140005ccf30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005ccfd0 sp=0x140005ccfd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 164 gp=0x14000584a80 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb59b0541?, 0x1?, 0xdf?, 0xdd?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005cd730 sp=0x140005cd710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005cd7d0 sp=0x140005cd730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005cd7d0 sp=0x140005cd7d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 150 gp=0x14000394a80 m=nil [GC worker (idle)]:
runtime.gopark(0x391c4e391672?, 0x1?, 0x66?, 0x6c?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005c8730 sp=0x140005c8710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005c87d0 sp=0x140005c8730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005c87d0 sp=0x140005c87d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 151 gp=0x14000394c40 m=nil [GC worker (idle)]:
runtime.gopark(0x103d2f7a0?, 0x1?, 0x8a?, 0xd9?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005c8f30 sp=0x140005c8f10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005c8fd0 sp=0x140005c8f30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005c8fd0 sp=0x140005c8fd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 178 gp=0x14000704380 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb57ffc5b?, 0x1?, 0xd9?, 0x44?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000716730 sp=0x14000716710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140007167d0 sp=0x14000716730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140007167d0 sp=0x140007167d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 194 gp=0x14000780000 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb598c0b0?, 0x3?, 0xb0?, 0x55?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000712730 sp=0x14000712710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140007127d0 sp=0x14000712730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140007127d0 sp=0x140007127d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 152 gp=0x14000394e00 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb59afd1e?, 0x3?, 0x8f?, 0x69?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140005c9730 sp=0x140005c9710 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140005c97d0 sp=0x140005c9730 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140005c97d0 sp=0x140005c97d0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 179 gp=0x14000704540 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb598c4ec?, 0x1?, 0x8a?, 0x3a?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000716f30 sp=0x14000716f10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000716fd0 sp=0x14000716f30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000716fd0 sp=0x14000716fd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 195 gp=0x140007801c0 m=nil [GC worker (idle)]:
runtime.gopark(0x391cb5800191?, 0x3?, 0x1f?, 0x86?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000712f30 sp=0x14000712f10 pc=0x102c38328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000712fd0 sp=0x14000712f30 pc=0x102c18b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000712fd0 sp=0x14000712fd0 pc=0x102c710b4
created by runtime.gcBgMarkStartWorkers in goroutine 107
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 1611 gp=0x14000604c40 m=nil [select]:
runtime.gopark(0x14000087f78?, 0x2?, 0xc8?, 0x7e?, 0x14000087f74?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000087e20 sp=0x14000087e00 pc=0x102c38328
runtime.selectgo(0x14000087f78, 0x14000087f70, 0x140041ff760?, 0x0, 0x14000087fa8?, 0x1)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/select.go:327 +0x614 fp=0x14000087f30 sp=0x14000087e20 pc=0x102c4b764
github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).closeModuleOnCanceledOrTimeout(0x1400024a800, {0x1036e08e8, 0x140005abc20}, 0x140003ca180)
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:45 +0x64 fp=0x14000087fa0 sp=0x14000087f30 pc=0x103177304
github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout.gowrap1()
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0x34 fp=0x14000087fd0 sp=0x14000087fa0 pc=0x103177264
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000087fd0 sp=0x14000087fd0 pc=0x102c710b4
created by github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout in goroutine 146
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0xa0
FAIL    github.com/bufbuild/buf/private/bufpkg/bufcheck 3.829s
FAIL
error: builder for '/nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv' failed with exit code 1;
       last 25 log lines:
       > goroutine 195 gp=0x140007801c0 m=nil [GC worker (idle)]:
       > runtime.gopark(0x391cb5800191?, 0x3?, 0x1f?, 0x86?, 0x0?)
       >        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000712f30 sp=0x14000712f10 pc=0x102c38328
       > runtime.gcBgMarkWorker()
       >        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000712fd0 sp=0x14000712f30 pc=0x102c18b88
       > runtime.goexit({})
       >      /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000712fd0 sp=0x14000712fd0 pc=0x102c710b4
       > created by runtime.gcBgMarkStartWorkers in goroutine 107
       >    /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28
       >
       > goroutine 1611 gp=0x14000604c40 m=nil [select]:
       > runtime.gopark(0x14000087f78?, 0x2?, 0xc8?, 0x7e?, 0x14000087f74?)
       >     /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000087e20 sp=0x14000087e00 pc=0x102c38328
       > runtime.selectgo(0x14000087f78, 0x14000087f70, 0x140041ff760?, 0x0, 0x14000087fa8?, 0x1)
       >        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/select.go:327 +0x614 fp=0x14000087f30 sp=0x14000087e20 pc=0x102c4b764
       > github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).closeModuleOnCanceledOrTimeout(0x1400024a800, {0x1036e08e8, 0x140005abc20}, 0x140003ca180)
       >     /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:45 +0x64 fp=0x14000087fa0 sp=0x14000087f30 pc=0x103177304
       > github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout.gowrap1()
       >         /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0x34 fp=0x14000087fd0 sp=0x14000087fa0 pc=0x103177264
       > runtime.goexit({})
       >     /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000087fd0 sp=0x14000087fd0 pc=0x102c710b4
       > created by github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout in goroutine 146
       >    /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0xa0
       > FAIL     github.com/bufbuild/buf/private/bufpkg/bufcheck 3.829s
       > FAIL
       For full logs, run 'nix log /nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv'.

~ on ☁️  daniils@streamelements.com took 2m5s
❯ nix shell nixpkgs#buf
error: builder for '/nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv' failed with exit code 1;
       last 25 log lines:
       > goroutine 182 gp=0x14000604a80 m=nil [GC worker (idle)]:
       > runtime.gopark(0x393acb75af73?, 0x3?, 0x5b?, 0x41?, 0x0?)
       >        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000644730 sp=0x14000644710 pc=0x104948328
       > runtime.gcBgMarkWorker()
       >        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006447d0 sp=0x14000644730 pc=0x104928b88
       > runtime.goexit({})
       >      /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006447d0 sp=0x140006447d0 pc=0x1049810b4
       > created by runtime.gcBgMarkStartWorkers in goroutine 62
       >     /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28
       >
       > goroutine 1581 gp=0x1400037b180 m=nil [select]:
       > runtime.gopark(0x14000641f78?, 0x2?, 0xc8?, 0x1e?, 0x14000641f74?)
       >     /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000641e20 sp=0x14000641e00 pc=0x104948328
       > runtime.selectgo(0x14000641f78, 0x14000641f70, 0x14000641f18?, 0x0, 0x0?, 0x1)
       >  /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/select.go:327 +0x614 fp=0x14000641f30 sp=0x14000641e20 pc=0x10495b764
       > github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).closeModuleOnCanceledOrTimeout(0x140087f9c00, {0x1053f08e8, 0x14004971860}, 0x140077e6000)
       >     /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:45 +0x64 fp=0x14000641fa0 sp=0x14000641f30 pc=0x104e87304
       > github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout.gowrap1()
       >         /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0x34 fp=0x14000641fd0 sp=0x14000641fa0 pc=0x104e87264
       > runtime.goexit({})
       >     /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000641fd0 sp=0x14000641fd0 pc=0x1049810b4
       > created by github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout in goroutine 133
       >    /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0xa0
       > FAIL     github.com/bufbuild/buf/private/bufpkg/bufcheck 3.901s
       > FAIL
       For full logs, run 'nix log /nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv'.

~ on ☁️  daniils@streamelements.com took 1m58s
❯ nix log /nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/4dr2ja2x96574bailhnain6xvnfwrl85-buf-1.44.0.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h6g638y6f32p8k90yb8savfgnk4vb8ad-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/y4nzxmk0ln843kicbja198yzjj0i3dfa-skip_broken_tests.patch
patching file private/buf/buftesting/buftesting.go
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/buf
Building subPackage ./cmd/protoc-gen-buf-breaking
Building subPackage ./cmd/protoc-gen-buf-lint
Building subPackage ./private/buf/bufapp
Building subPackage ./private/buf/bufcli
Building subPackage ./private/buf/bufconvert
Building subPackage ./private/buf/bufctl
Building subPackage ./private/buf/bufcurl
Building subPackage ./private/buf/buffetch
Building subPackage ./private/buf/buffetch/internal
Building subPackage ./private/buf/bufformat
Building subPackage ./private/buf/bufgen
Building subPackage ./private/buf/buflsp
Building subPackage ./private/buf/bufmigrate
Building subPackage ./private/buf/bufprint
Building subPackage ./private/buf/bufprotoc
Building subPackage ./private/buf/bufprotopluginexec
Building subPackage ./private/buf/bufstudioagent
Building subPackage ./private/buf/buftarget
Building subPackage ./private/buf/buftesting
Building subPackage ./private/buf/bufwkt/bufwktstore
Building subPackage ./private/buf/bufwkt/cmd/wkt-go-data
Building subPackage ./private/buf/bufworkspace
Building subPackage ./private/buf/cmd/buf
Building subPackage ./private/buf/cmd/buf/command/alpha/protoc
Building subPackage ./private/buf/cmd/buf/command/alpha/protoc/internal/protoc-gen-insertion-point-receiver
Building subPackage ./private/buf/cmd/buf/command/alpha/protoc/internal/protoc-gen-insertion-point-writer
Building subPackage ./private/buf/cmd/buf/command/alpha/registry/token/tokendelete
Building subPackage ./private/buf/cmd/buf/command/alpha/registry/token/tokenget
Building subPackage ./private/buf/cmd/buf/command/alpha/registry/token/tokenlist
Building subPackage ./private/buf/cmd/buf/command/beta/bufpluginv1
Building subPackage ./private/buf/cmd/buf/command/beta/bufpluginv1beta1
Building subPackage ./private/buf/cmd/buf/command/beta/bufpluginv2
Building subPackage ./private/buf/cmd/buf/command/beta/internal
Building subPackage ./private/buf/cmd/buf/command/beta/lsp
Building subPackage ./private/buf/cmd/buf/command/beta/price
Building subPackage ./private/buf/cmd/buf/command/beta/registry/plugin/plugindelete
Building subPackage ./private/buf/cmd/buf/command/beta/registry/plugin/pluginpush
Building subPackage ./private/buf/cmd/buf/command/beta/registry/webhook/webhookcreate
Building subPackage ./private/buf/cmd/buf/command/beta/registry/webhook/webhookdelete
Building subPackage ./private/buf/cmd/buf/command/beta/registry/webhook/webhooklist
Building subPackage ./private/buf/cmd/buf/command/beta/stats
Building subPackage ./private/buf/cmd/buf/command/beta/studioagent
Building subPackage ./private/buf/cmd/buf/command/breaking
Building subPackage ./private/buf/cmd/buf/command/build
Building subPackage ./private/buf/cmd/buf/command/config/configinit
Building subPackage ./private/buf/cmd/buf/command/config/configlsbreakingrules
Building subPackage ./private/buf/cmd/buf/command/config/configlslintrules
Building subPackage ./private/buf/cmd/buf/command/config/configlsmodules
Building subPackage ./private/buf/cmd/buf/command/config/configmigrate
Building subPackage ./private/buf/cmd/buf/command/config/internal
Building subPackage ./private/buf/cmd/buf/command/convert
Building subPackage ./private/buf/cmd/buf/command/curl
Building subPackage ./private/buf/cmd/buf/command/dep/depgraph
Building subPackage ./private/buf/cmd/buf/command/dep/depprune
Building subPackage ./private/buf/cmd/buf/command/dep/depupdate
Building subPackage ./private/buf/cmd/buf/command/dep/internal
Building subPackage ./private/buf/cmd/buf/command/export
Building subPackage ./private/buf/cmd/buf/command/format
Building subPackage ./private/buf/cmd/buf/command/generate
Building subPackage ./private/buf/cmd/buf/command/generate/internal/protoc-gen-top-level-type-names-yaml
Building subPackage ./private/buf/cmd/buf/command/lint
Building subPackage ./private/buf/cmd/buf/command/lsfiles
Building subPackage ./private/buf/cmd/buf/command/mod/internal
Building subPackage ./private/buf/cmd/buf/command/mod/modlsbreakingrules
Building subPackage ./private/buf/cmd/buf/command/mod/modlslintrules
Building subPackage ./private/buf/cmd/buf/command/mod/modopen
Building subPackage ./private/buf/cmd/buf/command/push
Building subPackage ./private/buf/cmd/buf/command/registry/commit/commitaddlabel
Building subPackage ./private/buf/cmd/buf/command/registry/commit/commitinfo
Building subPackage ./private/buf/cmd/buf/command/registry/commit/commitlist
Building subPackage ./private/buf/cmd/buf/command/registry/commit/commitresolve
Building subPackage ./private/buf/cmd/buf/command/registry/label/labelarchive
Building subPackage ./private/buf/cmd/buf/command/registry/label/labelinfo
Building subPackage ./private/buf/cmd/buf/command/registry/label/labellist
Building subPackage ./private/buf/cmd/buf/command/registry/label/labelunarchive
Building subPackage ./private/buf/cmd/buf/command/registry/module/modulecreate
Building subPackage ./private/buf/cmd/buf/command/registry/module/moduledelete
Building subPackage ./private/buf/cmd/buf/command/registry/module/moduledeprecate
Building subPackage ./private/buf/cmd/buf/command/registry/module/moduleinfo
Building subPackage ./private/buf/cmd/buf/command/registry/module/moduleundeprecate
Building subPackage ./private/buf/cmd/buf/command/registry/module/moduleupdate
Building subPackage ./private/buf/cmd/buf/command/registry/organization/organizationcreate
Building subPackage ./private/buf/cmd/buf/command/registry/organization/organizationdelete
Building subPackage ./private/buf/cmd/buf/command/registry/organization/organizationinfo
Building subPackage ./private/buf/cmd/buf/command/registry/organization/organizationupdate
Building subPackage ./private/buf/cmd/buf/command/registry/registrycc
Building subPackage ./private/buf/cmd/buf/command/registry/registrylogin
Building subPackage ./private/buf/cmd/buf/command/registry/registrylogout
Building subPackage ./private/buf/cmd/buf/command/registry/sdk/version
Building subPackage ./private/buf/cmd/buf/internal/internaltesting
Building subPackage ./private/buf/cmd/buf/workspacetests/other/proto/workspacetest
Building subPackage ./private/buf/cmd/internal
Building subPackage ./private/buf/cmd/protoc-gen-buf-breaking
Building subPackage ./private/buf/cmd/protoc-gen-buf-lint
Building subPackage ./private/bufpkg/bufanalysis
Building subPackage ./private/bufpkg/bufanalysis/bufanalysistesting
Building subPackage ./private/bufpkg/bufapi
Building subPackage ./private/bufpkg/bufcas
Building subPackage ./private/bufpkg/bufcheck
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver/internal/bufcheckserverbuild
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver/internal/bufcheckserverhandle
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver/internal/bufcheckserverutil
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver/internal/bufcheckserverutil/customfeatures/customfeatures
Building subPackage ./private/bufpkg/bufcheck/bufcheckserver/internal/buflintvalidate
Building subPackage ./private/bufpkg/bufcheck/internal/bufcheckopt
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-duplicate-category
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-duplicate-rule
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-panic
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-protovalidate-ext
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-rpc-ext
Building subPackage ./private/bufpkg/bufcheck/internal/cmd/buf-plugin-suffix
Building subPackage ./private/bufpkg/bufconfig
Building subPackage ./private/bufpkg/bufconnect
Building subPackage ./private/bufpkg/bufimage
Building subPackage ./private/bufpkg/bufimage/bufimagefuzz
Building subPackage ./private/bufpkg/bufimage/bufimagemodify
Building subPackage ./private/bufpkg/bufimage/bufimagemodify/internal
Building subPackage ./private/bufpkg/bufimage/bufimagetesting
Building subPackage ./private/bufpkg/bufimage/bufimageutil
Building subPackage ./private/bufpkg/bufmodule
Building subPackage ./private/bufpkg/bufmodule/bufmoduleapi
Building subPackage ./private/bufpkg/bufmodule/bufmoduleapi/cmd/buf-legacyfederation-go-data
Building subPackage ./private/bufpkg/bufmodule/bufmodulecache
Building subPackage ./private/bufpkg/bufmodule/bufmoduledebug
Building subPackage ./private/bufpkg/bufmodule/bufmodulestore
Building subPackage ./private/bufpkg/bufmodule/bufmoduletesting
Building subPackage ./private/bufpkg/bufmodule/bufmoduletesting/cmd/buf-digest
Building subPackage ./private/bufpkg/bufmodule/bufmoduletesting/cmd/buf-new-commit-id
Building subPackage ./private/bufpkg/bufprotocompile
Building subPackage ./private/bufpkg/bufprotoplugin
Building subPackage ./private/bufpkg/bufprotoplugin/bufprotopluginos
Building subPackage ./private/bufpkg/bufprotosource
Building subPackage ./private/bufpkg/bufreflect
Building subPackage ./private/bufpkg/bufremoteplugin
Building subPackage ./private/bufpkg/bufremoteplugin/bufremotepluginconfig
Building subPackage ./private/bufpkg/bufremoteplugin/bufremoteplugindocker
Building subPackage ./private/bufpkg/bufremoteplugin/bufremotepluginref
Building subPackage ./private/bufpkg/bufstyle
Building subPackage ./private/bufpkg/bufstyle/cmd/bufstyle
Building subPackage ./private/bufpkg/buftransport
Building subPackage ./private/gen/data/datalegacyfederation
Building subPackage ./private/gen/data/datawkt
Building subPackage ./private/gen/proto/connect/buf/alpha/audit/v1alpha1/auditv1alpha1connect
Building subPackage ./private/gen/proto/connect/buf/alpha/registry/v1alpha1/registryv1alpha1connect
Building subPackage ./private/gen/proto/connect/buf/alpha/webhook/v1alpha1/webhookv1alpha1connect
Building subPackage ./private/gen/proto/go/buf/alpha/audit/v1alpha1
Building subPackage ./private/gen/proto/go/buf/alpha/breaking/v1
Building subPackage ./private/gen/proto/go/buf/alpha/image/v1
Building subPackage ./private/gen/proto/go/buf/alpha/lint/v1
Building subPackage ./private/gen/proto/go/buf/alpha/module/v1alpha1
Building subPackage ./private/gen/proto/go/buf/alpha/registry/v1alpha1
Building subPackage ./private/gen/proto/go/buf/alpha/studio/v1alpha1
Building subPackage ./private/gen/proto/go/buf/alpha/webhook/v1alpha1
Building subPackage ./private/gen/proto/go/google/protobuf
Building subPackage ./private/gen/proto/go/grpc/reflection/v1
Building subPackage ./private/pkg/app
Building subPackage ./private/pkg/app/appcmd
Building subPackage ./private/pkg/app/appcmd/appcmdtesting
Building subPackage ./private/pkg/app/appext
Building subPackage ./private/pkg/bandeps
Building subPackage ./private/pkg/bandeps/cmd/bandeps
Building subPackage ./private/pkg/cache
Building subPackage ./private/pkg/cert/certclient
Building subPackage ./private/pkg/command
Building subPackage ./private/pkg/connectclient
Building subPackage ./private/pkg/dag
Building subPackage ./private/pkg/dag/dagtest
Building subPackage ./private/pkg/diff
Building subPackage ./private/pkg/diff/diffmyers
Building subPackage ./private/pkg/encoding
Building subPackage ./private/pkg/filelock
Building subPackage ./private/pkg/filepathext
Building subPackage ./private/pkg/git
Building subPackage ./private/pkg/git/cmd/git-ls-files-unstaged
Building subPackage ./private/pkg/github/githubtesting
Building subPackage ./private/pkg/httpauth
Building subPackage ./private/pkg/indent
Building subPackage ./private/pkg/interrupt
Building subPackage ./private/pkg/ioext
Building subPackage ./private/pkg/iotesting
Building subPackage ./private/pkg/licenseheader
Building subPackage ./private/pkg/licenseheader/cmd/license-header
Building subPackage ./private/pkg/netext
Building subPackage ./private/pkg/netrc
Building subPackage ./private/pkg/normalpath
Building subPackage ./private/pkg/oauth2
Building subPackage ./private/pkg/observabilityzap
Building subPackage ./private/pkg/osext
Building subPackage ./private/pkg/pluginrpcutil
Building subPackage ./private/pkg/protodescriptor
Building subPackage ./private/pkg/protoencoding
Building subPackage ./private/pkg/protogenutil
Building subPackage ./private/pkg/protosourcepath
Building subPackage ./private/pkg/protostat
Building subPackage ./private/pkg/protostat/protostatos
Building subPackage ./private/pkg/protostat/protostatstorage
Building subPackage ./private/pkg/prototesting
Building subPackage ./private/pkg/prototime
Building subPackage ./private/pkg/protoversion
Building subPackage ./private/pkg/refcount
Building subPackage ./private/pkg/shake256
Building subPackage ./private/pkg/slicesext
Building subPackage ./private/pkg/spdx/cmd/spdx-ts-data
Building subPackage ./private/pkg/storage
Building subPackage ./private/pkg/storage/cmd/ddiff
Building subPackage ./private/pkg/storage/cmd/storage-go-data
Building subPackage ./private/pkg/storage/storagearchive
Building subPackage ./private/pkg/storage/storagemem
Building subPackage ./private/pkg/storage/storagemem/internal
Building subPackage ./private/pkg/storage/storageos
Building subPackage ./private/pkg/storage/storagetesting
Building subPackage ./private/pkg/storage/storageutil
Building subPackage ./private/pkg/stringjson
Building subPackage ./private/pkg/stringutil
Building subPackage ./private/pkg/syncext
Building subPackage ./private/pkg/syserror
Building subPackage ./private/pkg/testingext
Building subPackage ./private/pkg/thread
Building subPackage ./private/pkg/tmp
Building subPackage ./private/pkg/tracing
Building subPackage ./private/pkg/transport/http/httpclient
Building subPackage ./private/pkg/transport/http/httpserver
Building subPackage ./private/pkg/uuidutil
Building subPackage ./private/pkg/verbose
Building subPackage ./private/pkg/wasm
Building subPackage ./private/pkg/zaputil
Building subPackage ./private/usage
buildPhase completed in 1 minutes 6 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/bufbuild/buf/private/buf/bufapp      0.199s
ok      github.com/bufbuild/buf/private/buf/bufcli      0.260s
ok      github.com/bufbuild/buf/private/buf/bufconvert  0.228s
ok      github.com/bufbuild/buf/private/buf/bufcurl     0.244s
ok      github.com/bufbuild/buf/private/buf/buffetch    0.242s
ok      github.com/bufbuild/buf/private/buf/buffetch/internal   0.223s
ok      github.com/bufbuild/buf/private/buf/bufformat   0.247s
ok      github.com/bufbuild/buf/private/buf/bufgen      0.244s
ok      github.com/bufbuild/buf/private/buf/bufprotoc   0.201s
ok      github.com/bufbuild/buf/private/buf/bufprotopluginexec  0.233s
ok      github.com/bufbuild/buf/private/buf/bufstudioagent      0.305s
ok      github.com/bufbuild/buf/private/buf/bufworkspace        0.242s
ok      github.com/bufbuild/buf/private/buf/cmd/buf     4.743s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/alpha/protoc        0.798s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/convert     0.416s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/command/generate    5.994s
ok      github.com/bufbuild/buf/private/buf/cmd/buf/workspacetests/other/proto/workspacetest    0.787s
ok      github.com/bufbuild/buf/private/buf/cmd/protoc-gen-buf-lint     0.384s
ok      github.com/bufbuild/buf/private/bufpkg/bufanalysis/bufanalysistesting   0.192s
ok      github.com/bufbuild/buf/private/bufpkg/bufcas   0.194s
unexpected fault address 0x1371237f5
fatal error: fault
[signal SIGBUS: bus error code=0x1 addr=0x1371237f5 pc=0x1371237f5]

goroutine 133 gp=0x14000369dc0 m=16 mp=0x14000501208 [running]:
runtime.throw({0x10504f50c?, 0x0?})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/panic.go:1023 +0x40 fp=0x14000c71d30 sp=0x14000c71d00 pc=0x104945590
runtime.sigpanic()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/signal_unix.go:878 +0x178 fp=0x14000c71d90 sp=0x14000c71d30 pc=0x10495f5e8
runtime: g 133: unexpected return pc for runtime.sigpanic called from 0x1371237f5
stack: frame={sp:0x14000c71d30, fp:0x14000c71d90} stack=[0x1400005a000,0x1400005e000)

created by testing.(*T).Run in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1742 +0x318

goroutine 1 gp=0x140000021c0 m=nil [chan receive]:
runtime.gopark(0x14000062060?, 0x6?, 0x38?, 0x19?, 0x104912818?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140001cb8f0 sp=0x140001cb8d0 pc=0x104948328
runtime.chanrecv(0x14000376460, 0x0, 0x1)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/chan.go:583 +0x404 fp=0x140001cb970 sp=0x140001cb8f0 pc=0x104912d34
runtime.chanrecv1(0x14000182ba0?, 0x105277640?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/chan.go:442 +0x14 fp=0x140001cb9a0 sp=0x140001cb970 pc=0x104912924
testing.tRunner.func1()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1650 +0x43c fp=0x140001cbb40 sp=0x140001cb9a0 pc=0x104a1336c
testing.tRunner(0x14000356000, 0x140002f1c58)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:1695 +0x128 fp=0x140001cbb90 sp=0x140001cbb40 pc=0x104a12ea8
testing.runTests(0x140001a76c8, {0x1059ce500, 0x75, 0x75}, {0x140002f1d18?, 0x1049f83a0?, 0x1059d6980?})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:2159 +0x3b0 fp=0x140001cbc80 sp=0x140001cbb90 pc=0x104a158b0
testing.(*M).Run(0x140001a3b80)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/testing/testing.go:2027 +0x5a4 fp=0x140001cbeb0 sp=0x140001cbc80 pc=0x104a145e4
main.main()
        _testmain.go:281 +0x16c fp=0x140001cbf40 sp=0x140001cbeb0 pc=0x10504dcbc
runtime.main()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:271 +0x28c fp=0x140001cbfd0 sp=0x140001cbf40 pc=0x104947ecc
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140001cbfd0 sp=0x140001cbfd0 pc=0x1049810b4

goroutine 2 gp=0x14000002c40 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000084f90 sp=0x14000084f70 pc=0x104948328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.forcegchelper()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:326 +0xb8 fp=0x14000084fd0 sp=0x14000084f90 pc=0x104948188
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000084fd0 sp=0x14000084fd0 pc=0x1049810b4
created by runtime.init.6 in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:314 +0x24

goroutine 3 gp=0x14000003180 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000085760 sp=0x14000085740 pc=0x104948328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.bgsweep(0x14000056070)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcsweep.go:318 +0x108 fp=0x140000857b0 sp=0x14000085760 pc=0x1049328f8
runtime.gcenable.gowrap1()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:203 +0x28 fp=0x140000857d0 sp=0x140000857b0 pc=0x104926a88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140000857d0 sp=0x140000857d0 pc=0x1049810b4
created by runtime.gcenable in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:203 +0x6c

goroutine 4 gp=0x140000036c0 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0xbe2243?, 0x0?, 0x0?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000085f60 sp=0x14000085f40 pc=0x104948328
runtime.goparkunlock(...)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:408
runtime.(*scavengerState).park(0x1059d6d60)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcscavenge.go:425 +0x5c fp=0x14000085f90 sp=0x14000085f60 pc=0x10493026c
runtime.bgscavenge(0x14000056070)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgcscavenge.go:658 +0xac fp=0x14000085fb0 sp=0x14000085f90 pc=0x10493082c
runtime.gcenable.gowrap2()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:204 +0x28 fp=0x14000085fd0 sp=0x14000085fb0 pc=0x104926a28
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000085fd0 sp=0x14000085fd0 pc=0x1049810b4
created by runtime.gcenable in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:204 +0xac

goroutine 18 gp=0x14000188380 m=nil [finalizer wait]:
runtime.gopark(0x0?, 0x1053e3b58?, 0x80?, 0x2?, 0x1000000010?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140019f8d80 sp=0x140019f8d60 pc=0x104948328
runtime.runfinq()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mfinal.go:194 +0x108 fp=0x140019f8fd0 sp=0x140019f8d80 pc=0x104925b58
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140019f8fd0 sp=0x140019f8fd0 pc=0x1049810b4
created by runtime.createfing in goroutine 1
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mfinal.go:164 +0x80

goroutine 146 gp=0x14000684380 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad402b56c?, 0x3?, 0xb9?, 0x4?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000698730 sp=0x14000698710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006987d0 sp=0x14000698730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006987d0 sp=0x140006987d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 162 gp=0x1400070c380 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad40209b6?, 0x1?, 0x63?, 0x97?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000694730 sp=0x14000694710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006947d0 sp=0x14000694730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006947d0 sp=0x140006947d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 97 gp=0x1400016d6c0 m=nil [GC worker (idle)]:
runtime.gopark(0x105a3f7a0?, 0x3?, 0xe9?, 0x6b?, 0x104a12e28?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000166730 sp=0x14000166710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140001667d0 sp=0x14000166730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140001667d0 sp=0x140001667d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 178 gp=0x14000604380 m=nil [GC worker (idle)]:
runtime.gopark(0x105a3f7a0?, 0x1?, 0x88?, 0x13?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000642730 sp=0x14000642710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006427d0 sp=0x14000642730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006427d0 sp=0x140006427d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 163 gp=0x1400070c540 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad403079e?, 0x3?, 0x6c?, 0xe2?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000694f30 sp=0x14000694f10 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000694fd0 sp=0x14000694f30 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000694fd0 sp=0x14000694fd0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 179 gp=0x14000604540 m=nil [GC worker (idle)]:
runtime.gopark(0x105a3f7a0?, 0x1?, 0x90?, 0x4b?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000642f30 sp=0x14000642f10 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000642fd0 sp=0x14000642f30 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000642fd0 sp=0x14000642fd0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 137 gp=0x1400037a540 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad402bb1e?, 0x1?, 0x2e?, 0x80?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x140000e1f30 sp=0x140000e1f10 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140000e1fd0 sp=0x140000e1f30 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140000e1fd0 sp=0x140000e1fd0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 138 gp=0x1400037a700 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad4022d07?, 0x3?, 0xbd?, 0x1f?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x1400063e730 sp=0x1400063e710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x1400063e7d0 sp=0x1400063e730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x1400063e7d0 sp=0x1400063e7d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 139 gp=0x1400037a8c0 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad4022d84?, 0x3?, 0x51?, 0x38?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x1400063ef30 sp=0x1400063ef10 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x1400063efd0 sp=0x1400063ef30 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x1400063efd0 sp=0x1400063efd0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 180 gp=0x14000604700 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad4036d04?, 0x3?, 0xfd?, 0x38?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000643730 sp=0x14000643710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006437d0 sp=0x14000643730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006437d0 sp=0x140006437d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 181 gp=0x140006048c0 m=nil [GC worker (idle)]:
runtime.gopark(0x393ad4035517?, 0x1?, 0x10?, 0x28?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000643f30 sp=0x14000643f10 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x14000643fd0 sp=0x14000643f30 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000643fd0 sp=0x14000643fd0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 182 gp=0x14000604a80 m=nil [GC worker (idle)]:
runtime.gopark(0x393acb75af73?, 0x3?, 0x5b?, 0x41?, 0x0?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000644730 sp=0x14000644710 pc=0x104948328
runtime.gcBgMarkWorker()
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1310 +0xd8 fp=0x140006447d0 sp=0x14000644730 pc=0x104928b88
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x140006447d0 sp=0x140006447d0 pc=0x1049810b4
created by runtime.gcBgMarkStartWorkers in goroutine 62
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/mgc.go:1234 +0x28

goroutine 1581 gp=0x1400037b180 m=nil [select]:
runtime.gopark(0x14000641f78?, 0x2?, 0xc8?, 0x1e?, 0x14000641f74?)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/proc.go:402 +0xc8 fp=0x14000641e20 sp=0x14000641e00 pc=0x104948328
runtime.selectgo(0x14000641f78, 0x14000641f70, 0x14000641f18?, 0x0, 0x0?, 0x1)
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/select.go:327 +0x614 fp=0x14000641f30 sp=0x14000641e20 pc=0x10495b764
github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).closeModuleOnCanceledOrTimeout(0x140087f9c00, {0x1053f08e8, 0x14004971860}, 0x140077e6000)
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:45 +0x64 fp=0x14000641fa0 sp=0x14000641f30 pc=0x104e87304
github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout.gowrap1()
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0x34 fp=0x14000641fd0 sp=0x14000641fa0 pc=0x104e87264
runtime.goexit({})
        /nix/store/rfcwglhhspqx5v5h0sl4b3py14i6vpxa-go-1.22.7/share/go/src/runtime/asm_arm64.s:1222 +0x4 fp=0x14000641fd0 sp=0x14000641fd0 pc=0x1049810b4
created by github.com/tetratelabs/wazero/internal/wasm.(*ModuleInstance).CloseModuleOnCanceledOrTimeout in goroutine 133
        /private/tmp/nix-build-buf-1.44.0.drv-0/source/vendor/github.com/tetratelabs/wazero/internal/wasm/module_instance.go:39 +0xa0
FAIL    github.com/bufbuild/buf/private/bufpkg/bufcheck 3.901s
FAIL
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/6b1ggkf1bi9wnppp0jphnlpxajq2zfn4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347479
