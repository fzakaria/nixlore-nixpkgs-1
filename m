From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama (aarch64-darwin, sandbox)
Date: Fri, 17 Jan 2025 04:19:43 +0000
Message-ID: <345333.c2597404403@nixpkgs.nixlore.dev>
In-Reply-To: <345333@nixpkgs.nixlore.dev>
References: <345333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345333#issuecomment-2597404403
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very different error with a more recent version

```
$ nix build \
    --option sandbox true \
    --option extra-sandbox-paths '' \
    github:nixos/nixpkgsebc074d89f759a7edea8921bdc8dbaf55f9db616#ollama
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/41dhijnzvqnf5x5v5qx8wbx4h221gkrv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
fatal: not a git repository (or any of the parent directories): .git
GOARCH=arm64 go build -buildmode=pie "-ldflags=-w -s \"-X=github.com/ollama/ollama/version.Version=\"  " -trimpath  -o dist/darwin-arm64/bin/ollama .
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
buildPhase completed in 1 minutes 48 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/ollama/ollama/api    0.252s
ok      github.com/ollama/ollama/app/lifecycle  0.241s
ok      github.com/ollama/ollama/cmd    0.400s
...skipping...
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mfinal.go:193 +0x108 fp=0x140000667d0 sp=0x14000066580 pc=0x1024e0368
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140000667d0 sp=0x140000667d0 pc=0x1025436c4
created by runtime.createfing in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mfinal.go:163 +0x80

goroutine 35 gp=0x140001848c0 m=nil [chan receive]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/proc.go:424 +0xc8 fp=0x140002046f0 sp=0x140002046d0 pc=0x10253b498
runtime.chanrecv(0x14000180460, 0x0, 0x1)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:639 +0x414 fp=0x14000204770 sp=0x140002046f0 pc=0x1024d1654
runtime.chanrecv1(0x0?, 0x0?)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/chan.go:489 +0x14 fp=0x140002047a0 sp=0x14000204770 pc=0x1024d1234
runtime.unique_runtime_registerUniqueMapCleanup.func1(...)
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1781
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1784 +0x3c fp=0x140002047d0 sp=0x140002047a0 pc=0x1024e438c
runtime.goexit({})
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x140002047d0 sp=0x140002047d0 pc=0x1025436c4
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
        /nix/store/bva4mymi5b2lhvvbccx8ipws89rar1d8-go-1.23.4/share/go/src/runtime/mgc.go:1779 +0xa0

r0      0x0
r1      0x0
r2      0x19926527c
r3      0x10
r4      0x1f57643b0
r5      0x10
r6      0x4000100
r7      0x0
r8      0x18e6c8f0d
r9      0x1f803c000
r10     0xffbffe0000000000
r11     0x1ffe2000000000
r12     0x600002778038
r13     0x60002000000102
r14     0x1000001f7bb81a1
r15     0x1f7bb81a0
r16     0x18e3359e8
r17     0x2001cb550
r18     0x0
r19     0x0
r20     0x0
r21     0x3
r22     0x13
r23     0x3cb9d69707
r24     0x8e41dc0be9fcd734
r25     0xbe71521dac
r26     0x102736800
r27     0x820
r28     0x102897a60
r29     0x16d934650
lr      0x18e335a6c
sp      0x16d934640
pc      0x18e514ed8
fault   0x18e514ed8
FAIL    github.com/ollama/ollama/discover       0.253s
FAIL
```
