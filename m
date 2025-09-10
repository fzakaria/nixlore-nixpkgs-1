From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: Failed to start server
Date: Wed, 10 Sep 2025 05:20:23 +0000
Message-ID: <389898.c3273357930@nixpkgs.nixlore.dev>
In-Reply-To: <389898@nixpkgs.nixlore.dev>
References: <389898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389898#issuecomment-3273357930
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error with the 0.11.4 version

```
ollama --version
Warning: could not connect to a running Ollama instance
Warning: client version is 0.11.4
```

```
ollama serve
time=2025-09-10T05:15:19.079Z level=INFO source=routes.go:1304 msg="server config" env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_CONTEXT_LENGTH:4096 OLLAMA_DEBUG:INFO OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/home/nixos/.ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NEW_ENGINE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:1 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://* vscode-file://*] OLLAMA_SCHED_SPREAD:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
time=2025-09-10T05:15:19.080Z level=INFO source=images.go:477 msg="total blobs: 0"
time=2025-09-10T05:15:19.080Z level=INFO source=images.go:484 msg="total unused blobs removed: 0"
time=2025-09-10T05:15:19.080Z level=INFO source=routes.go:1357 msg="Listening on 127.0.0.1:11434 (version 0.11.4)"
time=2025-09-10T05:15:19.080Z level=INFO source=gpu.go:217 msg="looking for compatible GPUs"
time=2025-09-10T05:15:22.682Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/lib/libcuda.so: cuda driver library init failure: 304"
time=2025-09-10T05:15:22.684Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/lib/libcuda.so.1: cuda driver library init failure: 304"
time=2025-09-10T05:15:22.685Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/lib/libcuda.so.1.1: cuda driver library init failure: 304"
SIGSEGV: segmentation violation
PC=0x78b814ff565d m=5 sigcode=1 addr=0x357
signal arrived during cgo execution

goroutine 1 gp=0xc000002380 m=5 mp=0xc000100008 [syscall]:
runtime.cgocall(0x1166fc0, 0xc000060a48)
        runtime/cgocall.go:167 +0x4b fp=0xc000060a20 sp=0xc0000609e8 pc=0x49738b
github.com/ollama/ollama/discover._Cfunc_nvcuda_init(0x78b7b8001d10, 0xc000493780)
        _cgo_gotypes.go:548 +0x3a fp=0xc000060a48 sp=0xc000060a20 pc=0x8582ba
github.com/ollama/ollama/discover.loadNVCUDAMgmt.func2(...)
        github.com/ollama/ollama/discover/gpu.go:593
github.com/ollama/ollama/discover.loadNVCUDAMgmt({0xc000493700, 0x6, 0x2027fc0?})
        github.com/ollama/ollama/discover/gpu.go:593 +0x1e9 fp=0xc000060b88 sp=0xc000060a48 pc=0x85e569
github.com/ollama/ollama/discover.initCudaHandles()
        github.com/ollama/ollama/discover/gpu.go:123 +0x4f6 fp=0xc000060d98 sp=0xc000060b88 pc=0x858ef6
github.com/ollama/ollama/discover.GetGPUInfo()
        github.com/ollama/ollama/discover/gpu.go:251 +0x61e fp=0xc000061a68 sp=0xc000060d98 pc=0x859dde
github.com/ollama/ollama/server.Serve({0x176bb28, 0xc0002d1140})
        github.com/ollama/ollama/server/routes.go:1389 +0x6ca fp=0xc000061d18 sp=0xc000061a68 pc=0x10cc14a
github.com/ollama/ollama/cmd.RunServer(0xc00027d500?, {0x215acc0?, 0x4?, 0x1591baa?})
        github.com/ollama/ollama/cmd/cmd.go:1337 +0x4a fp=0xc000061d58 sp=0xc000061d18 pc=0x10ef0ca
github.com/spf13/cobra.(*Command).execute(0xc0000d1808, {0x215acc0, 0x0, 0x0})
        github.com/spf13/cobra@v1.7.0/command.go:940 +0x894 fp=0xc000061e78 sp=0xc000061d58 pc=0x6131d4
github.com/spf13/cobra.(*Command).ExecuteC(0xc0000d0908)
        github.com/spf13/cobra@v1.7.0/command.go:1068 +0x3a5 fp=0xc000061f30 sp=0xc000061e78 pc=0x613a25
github.com/spf13/cobra.(*Command).Execute(...)
        github.com/spf13/cobra@v1.7.0/command.go:992
github.com/spf13/cobra.(*Command).ExecuteContext(...)
        github.com/spf13/cobra@v1.7.0/command.go:985
main.main()
        github.com/ollama/ollama/main.go:12 +0x4d fp=0xc000061f50 sp=0xc000061f30 pc=0x10f832d
runtime.main()
        runtime/proc.go:283 +0x28b fp=0xc000061fe0 sp=0xc000061f50 pc=0x4672ab
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000061fe8 sp=0xc000061fe0 pc=0x4a26a1

goroutine 2 gp=0xc000002e00 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a6fa8 sp=0xc0000a6f88 pc=0x49a80e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.forcegchelper()
        runtime/proc.go:348 +0xb3 fp=0xc0000a6fe0 sp=0xc0000a6fa8 pc=0x4675f3
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a6fe8 sp=0xc0000a6fe0 pc=0x4a26a1
created by runtime.init.7 in goroutine 1
        runtime/proc.go:336 +0x1a

goroutine 3 gp=0xc000003340 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a7780 sp=0xc0000a7760 pc=0x49a80e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.bgsweep(0xc0000d0000)
        runtime/mgcsweep.go:316 +0xdf fp=0xc0000a77c8 sp=0xc0000a7780 pc=0x451d7f
runtime.gcenable.gowrap1()
        runtime/mgc.go:204 +0x25 fp=0xc0000a77e0 sp=0xc0000a77c8 pc=0x4461e5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a77e8 sp=0xc0000a77e0 pc=0x4a26a1
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:204 +0x66

goroutine 4 gp=0xc000003500 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0x1758f80?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a7f78 sp=0xc0000a7f58 pc=0x49a80e
runtime.goparkunlock(...)
        runtime/proc.go:441
runtime.(*scavengerState).park(0x20ae6a0)
        runtime/mgcscavenge.go:425 +0x49 fp=0xc0000a7fa8 sp=0xc0000a7f78 pc=0x44f7c9
runtime.bgscavenge(0xc0000d0000)
        runtime/mgcscavenge.go:658 +0x59 fp=0xc0000a7fc8 sp=0xc0000a7fa8 pc=0x44fd59
runtime.gcenable.gowrap2()
        runtime/mgc.go:205 +0x25 fp=0xc0000a7fe0 sp=0xc0000a7fc8 pc=0x446185
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a7fe8 sp=0xc0000a7fe0 pc=0x4a26a1
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:205 +0xa5

goroutine 18 gp=0xc000102700 m=nil [finalizer wait]:
runtime.gopark(0x1b8?, 0xc000002380?, 0x1?, 0x23?, 0xc0000a6688?)
        runtime/proc.go:435 +0xce fp=0xc0000a6630 sp=0xc0000a6610 pc=0x49a80e
runtime.runfinq()
        runtime/mfinal.go:196 +0x107 fp=0xc0000a67e0 sp=0xc0000a6630 pc=0x4451a7
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a67e8 sp=0xc0000a67e0 pc=0x4a26a1
created by runtime.createfing in goroutine 1
        runtime/mfinal.go:166 +0x3d

goroutine 19 gp=0xc000103180 m=nil [chan receive]:
runtime.gopark(0xc0002ad5e0?, 0xc000486090?, 0x60?, 0x27?, 0x580508?)
        runtime/proc.go:435 +0xce fp=0xc0000a2718 sp=0xc0000a26f8 pc=0x49a80e
runtime.chanrecv(0xc000110310, 0x0, 0x1)
        runtime/chan.go:664 +0x445 fp=0xc0000a2790 sp=0xc0000a2718 pc=0x436c65
runtime.chanrecv1(0x0?, 0x0?)
        runtime/chan.go:506 +0x12 fp=0xc0000a27b8 sp=0xc0000a2790 pc=0x4367f2
runtime.unique_runtime_registerUniqueMapCleanup.func2(...)
        runtime/mgc.go:1797
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
        runtime/mgc.go:1800 +0x2f fp=0xc0000a27e0 sp=0xc0000a27b8 pc=0x44932f
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a27e8 sp=0xc0000a27e0 pc=0x4a26a1
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
        runtime/mgc.go:1795 +0x79

goroutine 20 gp=0xc000103500 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a2f38 sp=0xc0000a2f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a2fc8 sp=0xc0000a2f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a2fe0 sp=0xc0000a2fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a2fe8 sp=0xc0000a2fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 34 gp=0xc000436000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000504738 sp=0xc000504718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005047c8 sp=0xc000504738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005047e0 sp=0xc0005047c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005047e8 sp=0xc0005047e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 35 gp=0xc0004361c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000504f38 sp=0xc000504f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc000504fc8 sp=0xc000504f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000504fe0 sp=0xc000504fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000504fe8 sp=0xc000504fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 36 gp=0xc000436380 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000505738 sp=0xc000505718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005057c8 sp=0xc000505738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005057e0 sp=0xc0005057c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005057e8 sp=0xc0005057e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 50 gp=0xc000186000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000500738 sp=0xc000500718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005007c8 sp=0xc000500738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005007e0 sp=0xc0005007c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005007e8 sp=0xc0005007e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 21 gp=0xc0001036c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a3738 sp=0xc0000a3718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a37c8 sp=0xc0000a3738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a37e0 sp=0xc0000a37c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a37e8 sp=0xc0000a37e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 22 gp=0xc000103880 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a3f38 sp=0xc0000a3f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a3fc8 sp=0xc0000a3f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a3fe0 sp=0xc0000a3fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a3fe8 sp=0xc0000a3fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 23 gp=0xc000103a40 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a4738 sp=0xc0000a4718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a47c8 sp=0xc0000a4738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a47e0 sp=0xc0000a47c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a47e8 sp=0xc0000a47e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 24 gp=0xc000103c00 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a4f38 sp=0xc0000a4f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a4fc8 sp=0xc0000a4f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a4fe0 sp=0xc0000a4fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a4fe8 sp=0xc0000a4fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 37 gp=0xc0004368c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000505f38 sp=0xc000505f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc000505fc8 sp=0xc000505f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000505fe0 sp=0xc000505fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000505fe8 sp=0xc000505fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 5 gp=0xc000003a40 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a8738 sp=0xc0000a8718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a87c8 sp=0xc0000a8738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a87e0 sp=0xc0000a87c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a87e8 sp=0xc0000a87e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 51 gp=0xc0001861c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000500f38 sp=0xc000500f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc000500fc8 sp=0xc000500f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000500fe0 sp=0xc000500fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000500fe8 sp=0xc000500fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 38 gp=0xc000436a80 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000506738 sp=0xc000506718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005067c8 sp=0xc000506738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005067e0 sp=0xc0005067c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005067e8 sp=0xc0005067e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 39 gp=0xc000436c40 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000506f38 sp=0xc000506f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc000506fc8 sp=0xc000506f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000506fe0 sp=0xc000506fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000506fe8 sp=0xc000506fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 40 gp=0xc000436e00 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000507738 sp=0xc000507718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005077c8 sp=0xc000507738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005077e0 sp=0xc0005077c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005077e8 sp=0xc0005077e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 41 gp=0xc000436fc0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000507f38 sp=0xc000507f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc000507fc8 sp=0xc000507f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc000507fe0 sp=0xc000507fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000507fe8 sp=0xc000507fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 42 gp=0xc000437180 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00051c738 sp=0xc00051c718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc00051c7c8 sp=0xc00051c738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00051c7e0 sp=0xc00051c7c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00051c7e8 sp=0xc00051c7e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 25 gp=0xc000103dc0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a5738 sp=0xc0000a5718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a57c8 sp=0xc0000a5738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a57e0 sp=0xc0000a57c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a57e8 sp=0xc0000a57e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 52 gp=0xc000186380 m=nil [GC worker (idle)]:
runtime.gopark(0x13807000bfc?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc000501738 sp=0xc000501718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0005017c8 sp=0xc000501738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0005017e0 sp=0xc0005017c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0005017e8 sp=0xc0005017e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 26 gp=0xc0004e0000 m=nil [GC worker (idle)]:
runtime.gopark(0x215cee0?, 0x1?, 0xc3?, 0xcb?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc0000a5f38 sp=0xc0000a5f18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc0000a5fc8 sp=0xc0000a5f38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc0000a5fe0 sp=0xc0000a5fc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a5fe8 sp=0xc0000a5fe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 43 gp=0xc000437340 m=nil [GC worker (idle)]:
runtime.gopark(0x215cee0?, 0x1?, 0xe7?, 0xa2?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00051cf38 sp=0xc00051cf18 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc00051cfc8 sp=0xc00051cf38 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00051cfe0 sp=0xc00051cfc8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00051cfe8 sp=0xc00051cfe0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 44 gp=0xc000437500 m=nil [GC worker (idle)]:
runtime.gopark(0x13806fdec2e?, 0x1?, 0xaa?, 0xfd?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00051d738 sp=0xc00051d718 pc=0x49a80e
runtime.gcBgMarkWorker(0xc000111570)
        runtime/mgc.go:1423 +0xe9 fp=0xc00051d7c8 sp=0xc00051d738 pc=0x448649
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1339 +0x25 fp=0xc00051d7e0 sp=0xc00051d7c8 pc=0x448525
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00051d7e8 sp=0xc00051d7e0 pc=0x4a26a1
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1339 +0x105

goroutine 6 gp=0xc000187180 m=nil [select, locked to thread]:
runtime.gopark(0xc000501fa8?, 0x2?, 0xc0?, 0x80?, 0xc000501f94?)
        runtime/proc.go:435 +0xce fp=0xc000501e20 sp=0xc000501e00 pc=0x49a80e
runtime.selectgo(0xc000501fa8, 0xc000501f90, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:351 +0x837 fp=0xc000501f58 sp=0xc000501e20 pc=0x479757
runtime.ensureSigM.func1()
        runtime/signal_unix.go:1085 +0x192 fp=0xc000501fe0 sp=0xc000501f58 pc=0x495032
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000501fe8 sp=0xc000501fe0 pc=0x4a26a1
created by runtime.ensureSigM in goroutine 1
        runtime/signal_unix.go:1068 +0xc8

goroutine 27 gp=0xc000002000 m=7 mp=0xc000508008 [syscall]:
runtime.notetsleepg(0x215ba00, 0xffffffffffffffff)
        runtime/lock_futex.go:123 +0x29 fp=0xc00051afa0 sp=0xc00051af78 pc=0x43cd29
os/signal.signal_recv()
        runtime/sigqueue.go:152 +0x29 fp=0xc00051afc0 sp=0xc00051afa0 pc=0x49cce9
os/signal.loop()
        os/signal/signal_unix.go:23 +0x13 fp=0xc00051afe0 sp=0xc00051afc0 pc=0x7c83f3
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00051afe8 sp=0xc00051afe0 pc=0x4a26a1
created by os/signal.Notify.func1.1 in goroutine 1
        os/signal/signal.go:152 +0x1f

goroutine 28 gp=0xc000003c00 m=nil [chan receive]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:435 +0xce fp=0xc00051b700 sp=0xc00051b6e0 pc=0x49a80e
runtime.chanrecv(0xc00044d180, 0x0, 0x1)
        runtime/chan.go:664 +0x445 fp=0xc00051b778 sp=0xc00051b700 pc=0x436c65
runtime.chanrecv1(0x0?, 0x0?)
        runtime/chan.go:506 +0x12 fp=0xc00051b7a0 sp=0xc00051b778 pc=0x4367f2
github.com/ollama/ollama/server.Serve.func1()
        github.com/ollama/ollama/server/routes.go:1374 +0x3d fp=0xc00051b7e0 sp=0xc00051b7a0 pc=0x10cc47d
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00051b7e8 sp=0xc00051b7e0 pc=0x4a26a1
created by github.com/ollama/ollama/server.Serve in goroutine 1
        github.com/ollama/ollama/server/routes.go:1373 +0x67b

goroutine 29 gp=0xc000003dc0 m=nil [select]:
runtime.gopark(0xc0000b6f40?, 0x3?, 0x16?, 0x0?, 0xc0000b6cba?)
        runtime/proc.go:435 +0xce fp=0xc0000b6b28 sp=0xc0000b6b08 pc=0x49a80e
runtime.selectgo(0xc0000b6f40, 0xc0000b6cb4, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:351 +0x837 fp=0xc0000b6c60 sp=0xc0000b6b28 pc=0x479757
github.com/ollama/ollama/server.(*Scheduler).processPending(0xc000180b40, {0x176e180, 0xc00039e780})
        github.com/ollama/ollama/server/sched.go:118 +0xcf fp=0xc0000b6fb8 sp=0xc0000b6c60 pc=0x10d10af
github.com/ollama/ollama/server.(*Scheduler).Run.func1()
        github.com/ollama/ollama/server/sched.go:108 +0x1f fp=0xc0000b6fe0 sp=0xc0000b6fb8 pc=0x10d0fbf
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000b6fe8 sp=0xc0000b6fe0 pc=0x4a26a1
created by github.com/ollama/ollama/server.(*Scheduler).Run in goroutine 1
        github.com/ollama/ollama/server/sched.go:107 +0xb1

goroutine 30 gp=0xc0004e01c0 m=nil [select]:
runtime.gopark(0xc000527f50?, 0x3?, 0x3?, 0x0?, 0xc000527cd2?)
        runtime/proc.go:435 +0xce fp=0xc000527b48 sp=0xc000527b28 pc=0x49a80e
runtime.selectgo(0xc000527f50, 0xc000527ccc, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:351 +0x837 fp=0xc000527c80 sp=0xc000527b48 pc=0x479757
github.com/ollama/ollama/server.(*Scheduler).processCompleted(0xc000180b40, {0x176e180, 0xc00039e780})
        github.com/ollama/ollama/server/sched.go:318 +0xec fp=0xc000527fb8 sp=0xc000527c80 pc=0x10d244c
github.com/ollama/ollama/server.(*Scheduler).Run.func2()
        github.com/ollama/ollama/server/sched.go:112 +0x1f fp=0xc000527fe0 sp=0xc000527fb8 pc=0x10d0f7f
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000527fe8 sp=0xc000527fe0 pc=0x4a26a1
created by github.com/ollama/ollama/server.(*Scheduler).Run in goroutine 1
        github.com/ollama/ollama/server/sched.go:111 +0x10c

rax    0x0
rbx    0x0
rcx    0x0
rdx    0x0
rdi    0x0
rsi    0x0
rbp    0x78b81502ba08
rsp    0x78b7ccefc370
r8     0x0
r9     0x0
r10    0x0
r11    0x0
r12    0x78b7ccefc508
r13    0x0
r14    0x0
r15    0x78b7be8bdf05
rip    0x78b814ff565d
rflags 0x10246
cs     0x33
fs     0x0
gs     0x0
```
