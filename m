From: "Shobhit0109" <Shobhit0109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama: Failed to start server
Date: Fri, 14 Mar 2025 19:08:19 +0000
Message-ID: <389898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389898
X-GitHub-Login: Shobhit0109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Cannot start ollama on ubuntu wsl with win11 and nvidia geforce 3050ti.

Ollama downloaded using their script is working fine and also able to use nvidia gpu.

### Steps to reproduce

nix shell nixpkgs#ollama and then run with ollama serve.

### Expected behaviour

It should start with some warnings.

### Screenshots

_No response_

### Relevant log output

```console
Ollama nix output:
2025/03/14 18:59:24 routes.go:1153: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_DEBUG:false OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/home/shobhit/.ollama/models OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://*] OLLAMA_SCHED_SPREAD:false OLLAMA_TMPDIR: ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
time=2025-03-14T18:59:24.407Z level=INFO source=images.go:753 msg="total blobs: 0"
time=2025-03-14T18:59:24.408Z level=INFO source=images.go:760 msg="total unused blobs removed: 0"
time=2025-03-14T18:59:24.408Z level=INFO source=routes.go:1200 msg="Listening on 127.0.0.1:11434 (version 0.3.12)"
time=2025-03-14T18:59:24.408Z level=INFO source=common.go:135 msg="extracting embedded files" dir=/tmp/ollama2660296771/runners
time=2025-03-14T18:59:24.438Z level=INFO source=common.go:49 msg="Dynamic LLM libraries" runners="[cpu cpu_avx cpu_avx2]"
time=2025-03-14T18:59:24.438Z level=INFO source=gpu.go:199 msg="looking for compatible GPUs"
time=2025-03-14T18:59:24.438Z level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
time=2025-03-14T18:59:24.438Z level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
time=2025-03-14T18:59:24.438Z level=WARN source=gpu.go:669 msg="unable to locate gpu dependency libraries"
time=2025-03-14T18:59:31.076Z level=INFO source=gpu.go:560 msg="no nvidia devices detected" library=/usr/lib/x86_64-linux-gnu/libcuda.so.535.183.01
time=2025-03-14T18:59:31.082Z level=INFO source=gpu.go:560 msg="no nvidia devices detected" library=/usr/lib/wsl/lib/libcuda.so
time=2025-03-14T18:59:31.085Z level=INFO source=gpu.go:560 msg="no nvidia devices detected" library=/usr/lib/wsl/lib/libcuda.so.1
time=2025-03-14T18:59:31.089Z level=INFO source=gpu.go:560 msg="no nvidia devices detected" library=/usr/lib/wsl/lib/libcuda.so.1.1
SIGSEGV: segmentation violation
PC=0x7f2ba4ee263d m=8 sigcode=1 addr=0x357
signal arrived during cgo execution

goroutine 1 gp=0xc0000061c0 m=8 mp=0xc000421508 [syscall]:
runtime.cgocall(0xfcf420, 0xc00005ad60)
        runtime/cgocall.go:167 +0x4b fp=0xc00005ad38 sp=0xc00005ad00 pc=0x4a782b
github.com/ollama/ollama/gpu._Cfunc_nvcuda_init(0x7f2b38013440, 0xc00016b100)
        _cgo_gotypes.go:545 +0x3f fp=0xc00005ad60 sp=0xc00005ad38 pc=0x87b03f
github.com/ollama/ollama/gpu.LoadNVCUDAMgmt.func2(0x7f2b38013440, 0xc00016b100)
        github.com/ollama/ollama/gpu/gpu.go:552 +0x4a fp=0xc00005ad90 sp=0xc00005ad60 pc=0x88142a
github.com/ollama/ollama/gpu.LoadNVCUDAMgmt({0xc00016ad00, 0x7, 0x1e8f480?})
        github.com/ollama/ollama/gpu/gpu.go:552 +0x146 fp=0xc00005af48 sp=0xc00005ad90 pc=0x880dc6
github.com/ollama/ollama/gpu.initCudaHandles()
        github.com/ollama/ollama/gpu/gpu.go:116 +0x3f0 fp=0xc00005b118 sp=0xc00005af48 pc=0x87bb90
github.com/ollama/ollama/gpu.GetGPUInfo()
        github.com/ollama/ollama/gpu/gpu.go:231 +0x38d fp=0xc00005bb98 sp=0xc00005b118 pc=0x87c5ad
github.com/ollama/ollama/server.Serve({0x1728c58, 0xc00014a140})
        github.com/ollama/ollama/server/routes.go:1233 +0x62b fp=0xc00005bd18 sp=0xc00005bb98 pc=0xfa076b
github.com/ollama/ollama/cmd.RunServer(0xc0001e5200?, {0x1fa9d40?, 0x4?, 0x13147fd?})
        github.com/ollama/ollama/cmd/cmd.go:1167 +0x4a fp=0xc00005bd58 sp=0xc00005bd18 pc=0xfc5caa
github.com/spf13/cobra.(*Command).execute(0xc0004ca608, {0x1fa9d40, 0x0, 0x0})
        github.com/spf13/cobra@v1.7.0/command.go:940 +0x862 fp=0xc00005be78 sp=0xc00005bd58 pc=0x61a842
github.com/spf13/cobra.(*Command).ExecuteC(0xc00048db08)
        github.com/spf13/cobra@v1.7.0/command.go:1068 +0x3a5 fp=0xc00005bf30 sp=0xc00005be78 pc=0x61b085
github.com/spf13/cobra.(*Command).Execute(...)
        github.com/spf13/cobra@v1.7.0/command.go:992
github.com/spf13/cobra.(*Command).ExecuteContext(...)
        github.com/spf13/cobra@v1.7.0/command.go:985
main.main()
        github.com/ollama/ollama/main.go:12 +0x4d fp=0xc00005bf50 sp=0xc00005bf30 pc=0xfce3cd
runtime.main()
        runtime/proc.go:272 +0x28b fp=0xc00005bfe0 sp=0xc00005bf50 pc=0x47940b
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00005bfe8 sp=0xc00005bfe0 pc=0x4b6201

goroutine 2 gp=0xc000006c40 m=nil [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000090fa8 sp=0xc000090f88 pc=0x4adf2e
runtime.goparkunlock(...)
        runtime/proc.go:430
runtime.forcegchelper()
        runtime/proc.go:337 +0xb3 fp=0xc000090fe0 sp=0xc000090fa8 pc=0x479753
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000090fe8 sp=0xc000090fe0 pc=0x4b6201
created by runtime.init.7 in goroutine 1
        runtime/proc.go:325 +0x1a

goroutine 3 gp=0xc000007180 m=nil [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000091780 sp=0xc000091760 pc=0x4adf2e
runtime.goparkunlock(...)
        runtime/proc.go:430
runtime.bgsweep(0xc0000bc000)
        runtime/mgcsweep.go:317 +0xdf fp=0xc0000917c8 sp=0xc000091780 pc=0x463e5f
runtime.gcenable.gowrap1()
        runtime/mgc.go:204 +0x25 fp=0xc0000917e0 sp=0xc0000917c8 pc=0x458505
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000917e8 sp=0xc0000917e0 pc=0x4b6201
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:204 +0x66

goroutine 4 gp=0xc000007340 m=nil [GC scavenge wait]:
runtime.gopark(0x10000?, 0x3b9aca00?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000091f78 sp=0xc000091f58 pc=0x4adf2e
runtime.goparkunlock(...)
        runtime/proc.go:430
runtime.(*scavengerState).park(0x1ef9f80)
        runtime/mgcscavenge.go:425 +0x49 fp=0xc000091fa8 sp=0xc000091f78 pc=0x461829
runtime.bgscavenge(0xc0000bc000)
        runtime/mgcscavenge.go:658 +0x59 fp=0xc000091fc8 sp=0xc000091fa8 pc=0x461db9
runtime.gcenable.gowrap2()
        runtime/mgc.go:205 +0x25 fp=0xc000091fe0 sp=0xc000091fc8 pc=0x4584a5
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000091fe8 sp=0xc000091fe0 pc=0x4b6201
created by runtime.gcenable in goroutine 1
        runtime/mgc.go:205 +0xa5

goroutine 5 gp=0xc000007c00 m=nil [finalizer wait]:
runtime.gopark(0xc000090648?, 0x44ea45?, 0xb0?, 0x1?, 0xc0000061c0?)
        runtime/proc.go:424 +0xce fp=0xc000090620 sp=0xc000090600 pc=0x4adf2e
runtime.runfinq()
        runtime/mfinal.go:193 +0x107 fp=0xc0000907e0 sp=0xc000090620 pc=0x457587
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000907e8 sp=0xc0000907e0 pc=0x4b6201
created by runtime.createfing in goroutine 1
        runtime/mfinal.go:163 +0x3d

goroutine 6 gp=0xc0001d3500 m=nil [chan receive]:
runtime.gopark(0xc000092760?, 0x589a65?, 0xc0?, 0x69?, 0x173e400?)
        runtime/proc.go:424 +0xce fp=0xc000092718 sp=0xc0000926f8 pc=0x4adf2e
runtime.chanrecv(0xc000054380, 0x0, 0x1)
        runtime/chan.go:639 +0x41c fp=0xc000092790 sp=0xc000092718 pc=0x447c3c
runtime.chanrecv1(0x0?, 0x0?)
        runtime/chan.go:489 +0x12 fp=0xc0000927b8 sp=0xc000092790 pc=0x4477f2
runtime.unique_runtime_registerUniqueMapCleanup.func1(...)
        runtime/mgc.go:1781
runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
        runtime/mgc.go:1784 +0x2f fp=0xc0000927e0 sp=0xc0000927b8 pc=0x45b52f
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000927e8 sp=0xc0000927e0 pc=0x4b6201
created by unique.runtime_registerUniqueMapCleanup in goroutine 1
        runtime/mgc.go:1779 +0x96

goroutine 7 gp=0xc0001d3a40 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000092f38 sp=0xc000092f18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc000092fc8 sp=0xc000092f38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc000092fe0 sp=0xc000092fc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000092fe8 sp=0xc000092fe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 18 gp=0xc000504000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00008c738 sp=0xc00008c718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00008c7c8 sp=0xc00008c738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00008c7e0 sp=0xc00008c7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008c7e8 sp=0xc00008c7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 34 gp=0xc000104380 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011c738 sp=0xc00011c718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011c7c8 sp=0xc00011c738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011c7e0 sp=0xc00011c7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011c7e8 sp=0xc00011c7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 35 gp=0xc000104540 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011cf38 sp=0xc00011cf18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011cfc8 sp=0xc00011cf38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011cfe0 sp=0xc00011cfc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011cfe8 sp=0xc00011cfe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 36 gp=0xc000104700 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011d738 sp=0xc00011d718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011d7c8 sp=0xc00011d738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011d7e0 sp=0xc00011d7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011d7e8 sp=0xc00011d7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 8 gp=0xc0001d3c00 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000093738 sp=0xc000093718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc0000937c8 sp=0xc000093738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc0000937e0 sp=0xc0000937c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000937e8 sp=0xc0000937e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 37 gp=0xc0001048c0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011df38 sp=0xc00011df18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011dfc8 sp=0xc00011df38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011dfe0 sp=0xc00011dfc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011dfe8 sp=0xc00011dfe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 9 gp=0xc0001d3dc0 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000093f38 sp=0xc000093f18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc000093fc8 sp=0xc000093f38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc000093fe0 sp=0xc000093fc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000093fe8 sp=0xc000093fe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 10 gp=0xc0004a4000 m=nil [GC worker (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000118738 sp=0xc000118718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc0001187c8 sp=0xc000118738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc0001187e0 sp=0xc0001187c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0001187e8 sp=0xc0001187e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 19 gp=0xc0005041c0 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff99a10a?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00008cf38 sp=0xc00008cf18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00008cfc8 sp=0xc00008cf38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00008cfe0 sp=0xc00008cfc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008cfe8 sp=0xc00008cfe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 20 gp=0xc000504380 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff997f67?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00008d738 sp=0xc00008d718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00008d7c8 sp=0xc00008d738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00008d7e0 sp=0xc00008d7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00008d7e8 sp=0xc00008d7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 38 gp=0xc000104e00 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff997041?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011e738 sp=0xc00011e718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011e7c8 sp=0xc00011e738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011e7e0 sp=0xc00011e7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011e7e8 sp=0xc00011e7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 39 gp=0xc000104fc0 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff99696d?, 0x1?, 0xe8?, 0x27?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011ef38 sp=0xc00011ef18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011efc8 sp=0xc00011ef38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011efe0 sp=0xc00011efc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011efe8 sp=0xc00011efe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 50 gp=0xc000584000 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff9967ca?, 0x1?, 0xc9?, 0x69?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00058a738 sp=0xc00058a718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00058a7c8 sp=0xc00058a738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00058a7e0 sp=0xc00058a7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00058a7e8 sp=0xc00058a7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 11 gp=0xc0004a41c0 m=nil [GC worker (idle)]:
runtime.gopark(0x1fabf80?, 0x1?, 0x14?, 0xe9?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000118f38 sp=0xc000118f18 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc000118fc8 sp=0xc000118f38 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc000118fe0 sp=0xc000118fc8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000118fe8 sp=0xc000118fe0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 40 gp=0xc000105180 m=nil [GC worker (idle)]:
runtime.gopark(0x1442ff9966cd?, 0x1?, 0x39?, 0x56?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc00011f738 sp=0xc00011f718 pc=0x4adf2e
runtime.gcBgMarkWorker(0xc000055960)
        runtime/mgc.go:1412 +0xe9 fp=0xc00011f7c8 sp=0xc00011f738 pc=0x45a849
runtime.gcBgMarkStartWorkers.gowrap1()
        runtime/mgc.go:1328 +0x25 fp=0xc00011f7e0 sp=0xc00011f7c8 pc=0x45a725
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011f7e8 sp=0xc00011f7e0 pc=0x4b6201
created by runtime.gcBgMarkStartWorkers in goroutine 1
        runtime/mgc.go:1328 +0x105

goroutine 12 gp=0xc0005848c0 m=nil [select, locked to thread]:
runtime.gopark(0xc00011afa8?, 0x2?, 0xa8?, 0xae?, 0xc00011af94?)
        runtime/proc.go:424 +0xce fp=0xc00011ae30 sp=0xc00011ae10 pc=0x4adf2e
runtime.selectgo(0xc00011afa8, 0xc00011af90, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:335 +0x7a5 fp=0xc00011af58 sp=0xc00011ae30 pc=0x48b2e5
runtime.ensureSigM.func1()
        runtime/signal_unix.go:1077 +0x19f fp=0xc00011afe0 sp=0xc00011af58 pc=0x4a545f
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00011afe8 sp=0xc00011afe0 pc=0x4b6201
created by runtime.ensureSigM in goroutine 1
        runtime/signal_unix.go:1060 +0xc8

goroutine 51 gp=0xc0001056c0 m=3 mp=0xc000096e08 [syscall]:
runtime.notetsleepg(0x1faaaa0, 0xffffffffffffffff)
        runtime/lock_futex.go:246 +0x29 fp=0xc00058c7a0 sp=0xc00058c778 pc=0x44d969
os/signal.signal_recv()
        runtime/sigqueue.go:152 +0x29 fp=0xc00058c7c0 sp=0xc00058c7a0 pc=0x4b0269
os/signal.loop()
        os/signal/signal_unix.go:23 +0x13 fp=0xc00058c7e0 sp=0xc00058c7c0 pc=0x7f1c93
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc00058c7e8 sp=0xc00058c7e0 pc=0x4b6201
created by os/signal.Notify.func1.1 in goroutine 1
        os/signal/signal.go:151 +0x1f

goroutine 21 gp=0xc0004a48c0 m=nil [chan receive]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
        runtime/proc.go:424 +0xce fp=0xc000587f00 sp=0xc000587ee0 pc=0x4adf2e
runtime.chanrecv(0xc0002f0070, 0x0, 0x1)
        runtime/chan.go:639 +0x41c fp=0xc000587f78 sp=0xc000587f00 pc=0x447c3c
runtime.chanrecv1(0x0?, 0x0?)
        runtime/chan.go:489 +0x12 fp=0xc000587fa0 sp=0xc000587f78 pc=0x4477f2
github.com/ollama/ollama/server.Serve.func2()
        github.com/ollama/ollama/server/routes.go:1217 +0x3d fp=0xc000587fe0 sp=0xc000587fa0 pc=0xfa089d
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc000587fe8 sp=0xc000587fe0 pc=0x4b6201
created by github.com/ollama/ollama/server.Serve in goroutine 1
        github.com/ollama/ollama/server/routes.go:1216 +0x5a7

goroutine 66 gp=0xc0004a5340 m=nil [select]:
runtime.gopark(0xc0000a2f40?, 0x3?, 0xb8?, 0x15?, 0xc0000a2cfa?)
        runtime/proc.go:424 +0xce fp=0xc0000a2b78 sp=0xc0000a2b58 pc=0x4adf2e
runtime.selectgo(0xc0000a2f40, 0xc0000a2cf4, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:335 +0x7a5 fp=0xc0000a2ca0 sp=0xc0000a2b78 pc=0x48b2e5
github.com/ollama/ollama/server.(*Scheduler).processPending(0xc0001129c0, {0x172acb0, 0xc000139e50})
        github.com/ollama/ollama/server/sched.go:117 +0xcf fp=0xc0000a2fb8 sp=0xc0000a2ca0 pc=0xfa3d0f
github.com/ollama/ollama/server.(*Scheduler).Run.func1()
        github.com/ollama/ollama/server/sched.go:107 +0x1f fp=0xc0000a2fe0 sp=0xc0000a2fb8 pc=0xfa3c1f
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a2fe8 sp=0xc0000a2fe0 pc=0x4b6201
created by github.com/ollama/ollama/server.(*Scheduler).Run in goroutine 1
        github.com/ollama/ollama/server/sched.go:106 +0xb4

goroutine 67 gp=0xc000585180 m=nil [select]:
runtime.gopark(0xc0003cdf50?, 0x3?, 0x0?, 0x0?, 0xc0003cdd52?)
        runtime/proc.go:424 +0xce fp=0xc0003cdbd8 sp=0xc0003cdbb8 pc=0x4adf2e
runtime.selectgo(0xc0003cdf50, 0xc0003cdd4c, 0x0?, 0x0, 0x0?, 0x1)
        runtime/select.go:335 +0x7a5 fp=0xc0003cdd00 sp=0xc0003cdbd8 pc=0x48b2e5
github.com/ollama/ollama/server.(*Scheduler).processCompleted(0xc0001129c0, {0x172acb0, 0xc000139e50})
        github.com/ollama/ollama/server/sched.go:316 +0xec fp=0xc0003cdfb8 sp=0xc0003cdd00 pc=0xfa4f6c
github.com/ollama/ollama/server.(*Scheduler).Run.func2()
        github.com/ollama/ollama/server/sched.go:111 +0x1f fp=0xc0003cdfe0 sp=0xc0003cdfb8 pc=0xfa3bdf
runtime.goexit({})
        runtime/asm_amd64.s:1700 +0x1 fp=0xc0003cdfe8 sp=0xc0003cdfe0 pc=0x4b6201
created by github.com/ollama/ollama/server.(*Scheduler).Run in goroutine 1
        github.com/ollama/ollama/server/sched.go:110 +0x110

rax    0x0
rbx    0x0
rcx    0x0
rdx    0x0
rdi    0x0
rsi    0x0
rbp    0x7f2ba4f17a08
rsp    0x7f2b4e7fb3c0
r8     0x0
r9     0x0
r10    0x0
r11    0x0
r12    0x7f2b4e7fb558
r13    0x0
r14    0xc00016b100
r15    0x0
rip    0x7f2ba4ee263d
rflags 0x10246
cs     0x33
fs     0x0
gs     0x0


Ollama from the site output: (It is working)
2025/03/14 19:04:52 routes.go:1225: INFO server config env="map[CUDA_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_CONTEXT_LENGTH:2048 OLLAMA_DEBUG:false OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_INTEL_GPU:false OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/home/shobhit/.ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NEW_ENGINE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:0 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://* vscode-file://*] OLLAMA_SCHED_SPREAD:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
time=2025-03-14T19:04:52.649Z level=INFO source=images.go:432 msg="total blobs: 0"
time=2025-03-14T19:04:52.649Z level=INFO source=images.go:439 msg="total unused blobs removed: 0"
time=2025-03-14T19:04:52.649Z level=INFO source=routes.go:1292 msg="Listening on 127.0.0.1:11434 (version 0.6.0)"
time=2025-03-14T19:04:52.649Z level=INFO source=gpu.go:217 msg="looking for compatible GPUs"
time=2025-03-14T19:04:56.786Z level=INFO source=gpu.go:602 msg="no nvidia devices detected by library /usr/lib/x86_64-linux-gnu/libcuda.so.535.183.01"
time=2025-03-14T19:04:56.792Z level=INFO source=gpu.go:602 msg="no nvidia devices detected by library /usr/lib/wsl/lib/libcuda.so"
time=2025-03-14T19:04:56.793Z level=INFO source=gpu.go:602 msg="no nvidia devices detected by library /usr/lib/wsl/lib/libcuda.so.1"
time=2025-03-14T19:04:56.794Z level=INFO source=gpu.go:602 msg="no nvidia devices detected by library /usr/lib/wsl/lib/libcuda.so.1.1"
time=2025-03-14T19:04:56.921Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/drivers/nvhm.inf_amd64_5c197d2d97068bef/libcuda.so.1.1: cuda driver library init failure: 500"
time=2025-03-14T19:04:57.208Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/drivers/nvhm.inf_amd64_869e04ea7de16f26/libcuda.so.1.1: cuda driver library init failure: 500"
time=2025-03-14T19:04:57.746Z level=INFO source=gpu.go:612 msg="Unable to load cudart library /usr/lib/wsl/drivers/nvhmsi.inf_amd64_b4ad6117d31b235c/libcuda.so.1.1: cuda driver library init failure: 500"
time=2025-03-14T19:05:01.903Z level=INFO source=gpu.go:377 msg="no compatible GPUs were discovered"
time=2025-03-14T19:05:01.904Z level=INFO source=types.go:130 msg="inference compute" id=0 library=cpu variant="" compute="" driver=0.0 name="" total="15.3 GiB" available="8.2 GiB"
```

### Additional context

Windows ubuntu wsl with nested virtualization, cuda support enabled.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/shobhit/.nix-defexpr/50-home-manager/nixpkgs`


### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389898
