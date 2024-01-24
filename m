From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ollama: 0.1.17 -> 0.1.21
Date: Wed, 24 Jan 2024 16:13:07 +0000
Message-ID: <283496.c1908452968@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496#issuecomment-1908452968
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am stuck. If we want to use `nixpkgs`'s `llama-cpp`, the problem here is that they are building `llama-cpp`'s server in an unconventional way: https://github.com/ollama/ollama/blob/f63dc2db5c00de0f6b0b5ea9b53bb20e83513cea/llm/generate/gen_common.sh#L69.

I get ollama to run but then I get a segfault as soon as a request is done to the server.
```
$ ollama serve                                                                                                                                   go
2024/01/24 17:13:30 images.go:815: INFO total blobs: 17
2024/01/24 17:13:30 images.go:822: INFO total unused blobs removed: 0
[GIN-debug] [WARNING] Creating an Engine instance with the Logger and Recovery middleware already attached.

[GIN-debug] [WARNING] Running in "debug" mode. Switch to "release" mode in production.
 - using env:	export GIN_MODE=release
 - using code:	gin.SetMode(gin.ReleaseMode)

[GIN-debug] POST   /api/pull                 --> github.com/jmorganca/ollama/server.PullModelHandler (5 handlers)
[GIN-debug] POST   /api/generate             --> github.com/jmorganca/ollama/server.GenerateHandler (5 handlers)
[GIN-debug] POST   /api/chat                 --> github.com/jmorganca/ollama/server.ChatHandler (5 handlers)
[GIN-debug] POST   /api/embeddings           --> github.com/jmorganca/ollama/server.EmbeddingHandler (5 handlers)
[GIN-debug] POST   /api/create               --> github.com/jmorganca/ollama/server.CreateModelHandler (5 handlers)
[GIN-debug] POST   /api/push                 --> github.com/jmorganca/ollama/server.PushModelHandler (5 handlers)
[GIN-debug] POST   /api/copy                 --> github.com/jmorganca/ollama/server.CopyModelHandler (5 handlers)
[GIN-debug] DELETE /api/delete               --> github.com/jmorganca/ollama/server.DeleteModelHandler (5 handlers)
[GIN-debug] POST   /api/show                 --> github.com/jmorganca/ollama/server.ShowModelHandler (5 handlers)
[GIN-debug] POST   /api/blobs/:digest        --> github.com/jmorganca/ollama/server.CreateBlobHandler (5 handlers)
[GIN-debug] HEAD   /api/blobs/:digest        --> github.com/jmorganca/ollama/server.HeadBlobHandler (5 handlers)
[GIN-debug] GET    /                         --> github.com/jmorganca/ollama/server.(*Server).GenerateRoutes.func2 (5 handlers)
[GIN-debug] GET    /api/tags                 --> github.com/jmorganca/ollama/server.ListModelsHandler (5 handlers)
[GIN-debug] GET    /api/version              --> github.com/jmorganca/ollama/server.(*Server).GenerateRoutes.func3 (5 handlers)
[GIN-debug] HEAD   /                         --> github.com/jmorganca/ollama/server.(*Server).GenerateRoutes.func2 (5 handlers)
[GIN-debug] HEAD   /api/tags                 --> github.com/jmorganca/ollama/server.ListModelsHandler (5 handlers)
[GIN-debug] HEAD   /api/version              --> github.com/jmorganca/ollama/server.(*Server).GenerateRoutes.func3 (5 handlers)
2024/01/24 17:13:30 routes.go:943: INFO Listening on 127.0.0.1:11434 (version 0.0.0)
2024/01/24 17:13:30 payload_common.go:106: INFO Extracting dynamic libraries...
2024/01/24 17:13:30 payload_common.go:145: INFO Dynamic LLM libraries []
2024/01/24 17:13:30 gpu.go:91: INFO Detecting GPU type
2024/01/24 17:13:30 gpu.go:210: INFO Searching for GPU management library libnvidia-ml.so
2024/01/24 17:13:30 gpu.go:256: INFO Discovered GPU libraries: [/nix/store/c4njn7zcy1dkfbmcy76sjylk64y5sxqb-nvidia-x11-545.29.02-6.1.74/lib/libnvidia-ml.so.545.29.02]
2024/01/24 17:13:31 gpu.go:96: INFO Nvidia GPU detected
2024/01/24 17:13:31 gpu.go:137: INFO CUDA Compute Capability detected: 8.9
[GIN] 2024/01/24 - 17:13:37 | 200 |      39.364µs |       127.0.0.1 | HEAD     "/"
[GIN] 2024/01/24 - 17:13:37 | 200 |     379.472µs |       127.0.0.1 | POST     "/api/show"
[GIN] 2024/01/24 - 17:13:37 | 200 |     329.769µs |       127.0.0.1 | POST     "/api/show"
2024/01/24 17:13:38 gpu.go:137: INFO CUDA Compute Capability detected: 8.9
2024/01/24 17:13:38 gpu.go:137: INFO CUDA Compute Capability detected: 8.9
2024/01/24 17:13:38 cpu_common.go:11: INFO CPU has AVX2
loading library
2024/01/24 17:13:38 dyn_ext_server.go:90: INFO Loading Dynamic llm server:
2024/01/24 17:13:38 dyn_ext_server.go:145: INFO Initializing llama server
SIGSEGV: segmentation violation
PC=0x0 m=21 sigcode=1
signal arrived during cgo execution

goroutine 40 [syscall]:
runtime.cgocall(0x9b3bf0, 0xc0004f07f8)
	runtime/cgocall.go:157 +0x4b fp=0xc0004f07d0 sp=0xc0004f0798 pc=0x409b0b
github.com/jmorganca/ollama/llm._Cfunc_dyn_llama_server_init({0x7f5932a482d0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, ...}, ...)
	_cgo_gotypes.go:286 +0x45 fp=0xc0004f07f8 sp=0xc0004f07d0 pc=0x7c24e5
github.com/jmorganca/ollama/llm.newDynExtServer.func7(0xae3c5e?, 0xc?)
	github.com/jmorganca/ollama/llm/dyn_ext_server.go:148 +0xef fp=0xc0004f08e8 sp=0xc0004f07f8 pc=0x7c3a0f
github.com/jmorganca/ollama/llm.newDynExtServer({0x0, 0x0}, {0xc000038310, _}, {_, _, _}, {0x0, 0x0, 0x0}, ...)
	github.com/jmorganca/ollama/llm/dyn_ext_server.go:148 +0xa45 fp=0xc0004f0b88 sp=0xc0004f08e8 pc=0x7c36a5
github.com/jmorganca/ollama/llm.newLlmServer({{_, _, _}, {_, _}, {_, _}}, {_, _}, {0x0, ...}, ...)
	github.com/jmorganca/ollama/llm/llm.go:147 +0x36a fp=0xc0004f0d48 sp=0xc0004f0b88 pc=0x7bfeaa
github.com/jmorganca/ollama/llm.New({0x0?, 0x1000100000100?}, {0xc000038310, _}, {_, _, _}, {0x0, 0x0, 0x0}, ...)
	github.com/jmorganca/ollama/llm/llm.go:122 +0x6f9 fp=0xc0004f0fb8 sp=0xc0004f0d48 pc=0x7bf8d9
github.com/jmorganca/ollama/server.load(0xc0004f4000?, 0xc0004f4000, {{0x0, 0x800, 0x200, 0x1, 0xffffffffffffffff, 0x0, 0x0, 0x1, ...}, ...}, ...)
	github.com/jmorganca/ollama/server/routes.go:83 +0x3a5 fp=0xc0004f1138 sp=0xc0004f0fb8 pc=0x98ff45
github.com/jmorganca/ollama/server.ChatHandler(0xc000110200)
	github.com/jmorganca/ollama/server/routes.go:1071 +0x828 fp=0xc0004f1748 sp=0xc0004f1138 pc=0x99a888
github.com/gin-gonic/gin.(*Context).Next(...)
	github.com/gin-gonic/gin@v1.9.1/context.go:174
github.com/jmorganca/ollama/server.(*Server).GenerateRoutes.func1(0xc000110200)
	github.com/jmorganca/ollama/server/routes.go:883 +0x68 fp=0xc0004f1780 sp=0xc0004f1748 pc=0x9993c8
github.com/gin-gonic/gin.(*Context).Next(...)
	github.com/gin-gonic/gin@v1.9.1/context.go:174
github.com/gin-gonic/gin.CustomRecoveryWithWriter.func1(0xc000110200)
	github.com/gin-gonic/gin@v1.9.1/recovery.go:102 +0x7a fp=0xc0004f17d0 sp=0xc0004f1780 pc=0x974b1a
github.com/gin-gonic/gin.(*Context).Next(...)
	github.com/gin-gonic/gin@v1.9.1/context.go:174
github.com/gin-gonic/gin.LoggerWithConfig.func1(0xc000110200)
	github.com/gin-gonic/gin@v1.9.1/logger.go:240 +0xde fp=0xc0004f1980 sp=0xc0004f17d0 pc=0x973cbe
github.com/gin-gonic/gin.(*Context).Next(...)
	github.com/gin-gonic/gin@v1.9.1/context.go:174
github.com/gin-gonic/gin.(*Engine).handleHTTPRequest(0xc000102820, 0xc000110200)
	github.com/gin-gonic/gin@v1.9.1/gin.go:620 +0x65b fp=0xc0004f1b08 sp=0xc0004f1980 pc=0x972d7b
github.com/gin-gonic/gin.(*Engine).ServeHTTP(0xc000102820, {0x1199200?, 0xc00051c460}, 0xc000238300)
	github.com/gin-gonic/gin@v1.9.1/gin.go:576 +0x1dd fp=0xc0004f1b48 sp=0xc0004f1b08 pc=0x97253d
net/http.serverHandler.ServeHTTP({0x1197520?}, {0x1199200?, 0xc00051c460?}, 0x6?)
	net/http/server.go:2938 +0x8e fp=0xc0004f1b78 sp=0xc0004f1b48 pc=0x6ce08e
net/http.(*conn).serve(0xc000124480, {0x119a868, 0xc000487d40})
	net/http/server.go:2009 +0x5f4 fp=0xc0004f1fb8 sp=0xc0004f1b78 pc=0x6c9f74
net/http.(*Server).Serve.func3()
	net/http/server.go:3086 +0x28 fp=0xc0004f1fe0 sp=0xc0004f1fb8 pc=0x6ce8a8
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004f1fe8 sp=0xc0004f1fe0 pc=0x46e001
created by net/http.(*Server).Serve in goroutine 1
	net/http/server.go:3086 +0x5cb

goroutine 1 [IO wait]:
runtime.gopark(0x480810?, 0xc0004db848?, 0x98?, 0xb8?, 0x4f67fd?)
	runtime/proc.go:398 +0xce fp=0xc00057b828 sp=0xc00057b808 pc=0x43e60e
runtime.netpollblock(0x46c072?, 0x4092a6?, 0x0?)
	runtime/netpoll.go:564 +0xf7 fp=0xc00057b860 sp=0xc00057b828 pc=0x4370b7
internal/poll.runtime_pollWait(0x7f58eb8cae28, 0x72)
	runtime/netpoll.go:343 +0x85 fp=0xc00057b880 sp=0xc00057b860 pc=0x468825
internal/poll.(*pollDesc).wait(0xc00049a000?, 0x4?, 0x0)
	internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc00057b8a8 sp=0xc00057b880 pc=0x4ef447
internal/poll.(*pollDesc).waitRead(...)
	internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Accept(0xc00049a000)
	internal/poll/fd_unix.go:611 +0x2ac fp=0xc00057b950 sp=0xc00057b8a8 pc=0x4f492c
net.(*netFD).accept(0xc00049a000)
	net/fd_unix.go:172 +0x29 fp=0xc00057ba08 sp=0xc00057b950 pc=0x56b4e9
net.(*TCPListener).accept(0xc0004735c0)
	net/tcpsock_posix.go:152 +0x1e fp=0xc00057ba30 sp=0xc00057ba08 pc=0x58031e
net.(*TCPListener).Accept(0xc0004735c0)
	net/tcpsock.go:315 +0x30 fp=0xc00057ba60 sp=0xc00057ba30 pc=0x57f4d0
net/http.(*onceCloseListener).Accept(0xc000124480?)
	<autogenerated>:1 +0x24 fp=0xc00057ba78 sp=0xc00057ba60 pc=0x6f0e24
net/http.(*Server).Serve(0xc0004dc000, {0x1198ff0, 0xc0004735c0})
	net/http/server.go:3056 +0x364 fp=0xc00057bba8 sp=0xc00057ba78 pc=0x6ce4e4
github.com/jmorganca/ollama/server.Serve({0x1198ff0, 0xc0004735c0})
	github.com/jmorganca/ollama/server/routes.go:970 +0x494 fp=0xc00057bc98 sp=0xc00057bba8 pc=0x9998b4
github.com/jmorganca/ollama/cmd.RunServer(0xc000498300?, {0x15d7020?, 0x4?, 0xacbb01?})
	github.com/jmorganca/ollama/cmd/cmd.go:690 +0x199 fp=0xc00057bd30 sp=0xc00057bc98 pc=0x9abc99
github.com/spf13/cobra.(*Command).execute(0xc000457800, {0x15d7020, 0x0, 0x0})
	github.com/spf13/cobra@v1.7.0/command.go:940 +0x87c fp=0xc00057be68 sp=0xc00057bd30 pc=0x763bdc
github.com/spf13/cobra.(*Command).ExecuteC(0xc000456c00)
	github.com/spf13/cobra@v1.7.0/command.go:1068 +0x3a5 fp=0xc00057bf20 sp=0xc00057be68 pc=0x764405
github.com/spf13/cobra.(*Command).Execute(...)
	github.com/spf13/cobra@v1.7.0/command.go:992
github.com/spf13/cobra.(*Command).ExecuteContext(...)
	github.com/spf13/cobra@v1.7.0/command.go:985
main.main()
	github.com/jmorganca/ollama/main.go:11 +0x4d fp=0xc00057bf40 sp=0xc00057bf20 pc=0x9b2d0d
runtime.main()
	runtime/proc.go:267 +0x2bb fp=0xc00057bfe0 sp=0xc00057bf40 pc=0x43e1bb
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00057bfe8 sp=0xc00057bfe0 pc=0x46e001

goroutine 2 [force gc (idle)]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000092fa8 sp=0xc000092f88 pc=0x43e60e
runtime.goparkunlock(...)
	runtime/proc.go:404
runtime.forcegchelper()
	runtime/proc.go:322 +0xb3 fp=0xc000092fe0 sp=0xc000092fa8 pc=0x43e493
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000092fe8 sp=0xc000092fe0 pc=0x46e001
created by runtime.init.6 in goroutine 1
	runtime/proc.go:310 +0x1a

goroutine 3 [GC sweep wait]:
runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000093778 sp=0xc000093758 pc=0x43e60e
runtime.goparkunlock(...)
	runtime/proc.go:404
runtime.bgsweep(0x0?)
	runtime/mgcsweep.go:321 +0xdf fp=0xc0000937c8 sp=0xc000093778 pc=0x42a57f
runtime.gcenable.func1()
	runtime/mgc.go:200 +0x25 fp=0xc0000937e0 sp=0xc0000937c8 pc=0x41f6c5
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000937e8 sp=0xc0000937e0 pc=0x46e001
created by runtime.gcenable in goroutine 1
	runtime/mgc.go:200 +0x66

goroutine 4 [GC scavenge wait]:
runtime.gopark(0x45203e?, 0x3b9aca00?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000093f70 sp=0xc000093f50 pc=0x43e60e
runtime.goparkunlock(...)
	runtime/proc.go:404
runtime.(*scavengerState).park(0x15a73a0)
	runtime/mgcscavenge.go:425 +0x49 fp=0xc000093fa0 sp=0xc000093f70 pc=0x427de9
runtime.bgscavenge(0x0?)
	runtime/mgcscavenge.go:658 +0x59 fp=0xc000093fc8 sp=0xc000093fa0 pc=0x428399
runtime.gcenable.func2()
	runtime/mgc.go:201 +0x25 fp=0xc000093fe0 sp=0xc000093fc8 pc=0x41f665
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000093fe8 sp=0xc000093fe0 pc=0x46e001
created by runtime.gcenable in goroutine 1
	runtime/mgc.go:201 +0xa5

goroutine 5 [finalizer wait]:
runtime.gopark(0x198?, 0xac4ac0?, 0x1?, 0xf7?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000092620 sp=0xc000092600 pc=0x43e60e
runtime.runfinq()
	runtime/mfinal.go:193 +0x107 fp=0xc0000927e0 sp=0xc000092620 pc=0x41e6e7
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000927e8 sp=0xc0000927e0 pc=0x46e001
created by runtime.createfing in goroutine 1
	runtime/mfinal.go:163 +0x3d

goroutine 6 [GC worker (idle)]:
runtime.gopark(0x15d8d40?, 0x1?, 0x25?, 0x6?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000094750 sp=0xc000094730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0000947e0 sp=0xc000094750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000947e8 sp=0xc0000947e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 7 [GC worker (idle)]:
runtime.gopark(0xc000073228?, 0x1?, 0xf7?, 0x0?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000094f50 sp=0xc000094f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc000094fe0 sp=0xc000094f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000094fe8 sp=0xc000094fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 8 [GC worker (idle)]:
runtime.gopark(0x15d8d40?, 0x1?, 0x8b?, 0xba?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000095750 sp=0xc000095730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0000957e0 sp=0xc000095750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000957e8 sp=0xc0000957e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 9 [GC worker (idle)]:
runtime.gopark(0x146b643c0730?, 0x3?, 0xf2?, 0xdd?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000095f50 sp=0xc000095f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc000095fe0 sp=0xc000095f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000095fe8 sp=0xc000095fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 10 [GC worker (idle)]:
runtime.gopark(0x146b643c3aed?, 0x3?, 0xcb?, 0x8c?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc00008e750 sp=0xc00008e730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc00008e7e0 sp=0xc00008e750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00008e7e8 sp=0xc00008e7e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 11 [GC worker (idle)]:
runtime.gopark(0x146b643c01a1?, 0x3?, 0xd9?, 0xa2?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc00008ef50 sp=0xc00008ef30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc00008efe0 sp=0xc00008ef50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00008efe8 sp=0xc00008efe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 18 [GC worker (idle)]:
runtime.gopark(0x146b643c3b83?, 0x3?, 0xff?, 0x58?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000508750 sp=0xc000508730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0005087e0 sp=0xc000508750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0005087e8 sp=0xc0005087e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 34 [GC worker (idle)]:
runtime.gopark(0x146b643c08b7?, 0x3?, 0xda?, 0x6?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000504750 sp=0xc000504730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0005047e0 sp=0xc000504750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0005047e8 sp=0xc0005047e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 12 [GC worker (idle)]:
runtime.gopark(0x146b643c1474?, 0x3?, 0x93?, 0xcd?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc00008f750 sp=0xc00008f730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc00008f7e0 sp=0xc00008f750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00008f7e8 sp=0xc00008f7e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 35 [GC worker (idle)]:
runtime.gopark(0x146b643c07e4?, 0x1?, 0xcb?, 0x5c?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000504f50 sp=0xc000504f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc000504fe0 sp=0xc000504f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000504fe8 sp=0xc000504fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 36 [GC worker (idle)]:
runtime.gopark(0x146b643c007f?, 0x1?, 0x50?, 0x31?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000505750 sp=0xc000505730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0005057e0 sp=0xc000505750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0005057e8 sp=0xc0005057e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 13 [GC worker (idle)]:
runtime.gopark(0x146b643c13c0?, 0x3?, 0x7?, 0x81?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc00008ff50 sp=0xc00008ff30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc00008ffe0 sp=0xc00008ff50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00008ffe8 sp=0xc00008ffe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 14 [GC worker (idle)]:
runtime.gopark(0x146b643c3cf6?, 0x3?, 0x19?, 0x1?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000090750 sp=0xc000090730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0000907e0 sp=0xc000090750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000907e8 sp=0xc0000907e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 15 [GC worker (idle)]:
runtime.gopark(0x146b643c13ca?, 0x3?, 0xd3?, 0x27?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000090f50 sp=0xc000090f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc000090fe0 sp=0xc000090f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000090fe8 sp=0xc000090fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 16 [GC worker (idle)]:
runtime.gopark(0x146b643c083f?, 0x1?, 0xfa?, 0x66?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000091750 sp=0xc000091730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0000917e0 sp=0xc000091750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0000917e8 sp=0xc0000917e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 50 [GC worker (idle)]:
runtime.gopark(0x15d8d40?, 0x3?, 0xcb?, 0x51?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000091f50 sp=0xc000091f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc000091fe0 sp=0xc000091f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000091fe8 sp=0xc000091fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 51 [GC worker (idle)]:
runtime.gopark(0x146b643c00bb?, 0x3?, 0xb8?, 0x7?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c0750 sp=0xc0004c0730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c07e0 sp=0xc0004c0750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c07e8 sp=0xc0004c07e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 52 [GC worker (idle)]:
runtime.gopark(0x146b643be6d2?, 0x3?, 0xb7?, 0xf4?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c0f50 sp=0xc0004c0f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c0fe0 sp=0xc0004c0f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c0fe8 sp=0xc0004c0fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 53 [GC worker (idle)]:
runtime.gopark(0x146b643c08cb?, 0x3?, 0x8?, 0x2a?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c1750 sp=0xc0004c1730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c17e0 sp=0xc0004c1750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c17e8 sp=0xc0004c17e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 54 [GC worker (idle)]:
runtime.gopark(0x146b643c06cc?, 0x3?, 0x87?, 0x1c?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c1f50 sp=0xc0004c1f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c1fe0 sp=0xc0004c1f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c1fe8 sp=0xc0004c1fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 55 [GC worker (idle)]:
runtime.gopark(0x146b643c0849?, 0x1?, 0x44?, 0x3e?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c2750 sp=0xc0004c2730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c27e0 sp=0xc0004c2750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c27e8 sp=0xc0004c27e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 56 [GC worker (idle)]:
runtime.gopark(0x146b643c045f?, 0x3?, 0x73?, 0x47?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c2f50 sp=0xc0004c2f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c2fe0 sp=0xc0004c2f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c2fe8 sp=0xc0004c2fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 57 [GC worker (idle)]:
runtime.gopark(0x15d8d40?, 0x3?, 0x4?, 0x4f?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c3750 sp=0xc0004c3730 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c37e0 sp=0xc0004c3750 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c37e8 sp=0xc0004c37e0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 58 [GC worker (idle)]:
runtime.gopark(0x146b643c0405?, 0x1?, 0xee?, 0xa7?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc0004c3f50 sp=0xc0004c3f30 pc=0x43e60e
runtime.gcBgMarkWorker()
	runtime/mgc.go:1295 +0xe5 fp=0xc0004c3fe0 sp=0xc0004c3f50 pc=0x421245
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004c3fe8 sp=0xc0004c3fe0 pc=0x46e001
created by runtime.gcBgMarkStartWorkers in goroutine 1
	runtime/mgc.go:1219 +0x1c

goroutine 59 [select, locked to thread]:
runtime.gopark(0xc000507fa8?, 0x2?, 0xa9?, 0xe8?, 0xc000507fa4?)
	runtime/proc.go:398 +0xce fp=0xc000507e38 sp=0xc000507e18 pc=0x43e60e
runtime.selectgo(0xc000507fa8, 0xc000507fa0, 0x0?, 0x0, 0x0?, 0x1)
	runtime/select.go:327 +0x725 fp=0xc000507f58 sp=0xc000507e38 pc=0x44e145
runtime.ensureSigM.func1()
	runtime/signal_unix.go:1014 +0x19f fp=0xc000507fe0 sp=0xc000507f58 pc=0x46517f
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000507fe8 sp=0xc000507fe0 pc=0x46e001
created by runtime.ensureSigM in goroutine 1
	runtime/signal_unix.go:997 +0xc8

goroutine 37 [syscall]:
runtime.notetsleepg(0x0?, 0x0?)
	runtime/lock_futex.go:236 +0x29 fp=0xc0004be7a0 sp=0xc0004be768 pc=0x411209
os/signal.signal_recv()
	runtime/sigqueue.go:152 +0x29 fp=0xc0004be7c0 sp=0xc0004be7a0 pc=0x46a9c9
os/signal.loop()
	os/signal/signal_unix.go:23 +0x13 fp=0xc0004be7e0 sp=0xc0004be7c0 pc=0x6f3853
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0004be7e8 sp=0xc0004be7e0 pc=0x46e001
created by os/signal.Notify.func1.1 in goroutine 1
	os/signal/signal.go:151 +0x1f

goroutine 19 [chan receive]:
runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
	runtime/proc.go:398 +0xce fp=0xc000186718 sp=0xc0001866f8 pc=0x43e60e
runtime.chanrecv(0xc0001cb8c0, 0x0, 0x1)
	runtime/chan.go:583 +0x3cd fp=0xc000186790 sp=0xc000186718 pc=0x40beed
runtime.chanrecv1(0x0?, 0x0?)
	runtime/chan.go:442 +0x12 fp=0xc0001867b8 sp=0xc000186790 pc=0x40baf2
github.com/jmorganca/ollama/server.Serve.func1()
	github.com/jmorganca/ollama/server/routes.go:952 +0x25 fp=0xc0001867e0 sp=0xc0001867b8 pc=0x999945
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc0001867e8 sp=0xc0001867e0 pc=0x46e001
created by github.com/jmorganca/ollama/server.Serve in goroutine 1
	github.com/jmorganca/ollama/server/routes.go:951 +0x407

goroutine 38 [IO wait]:
runtime.gopark(0x7?, 0xb?, 0x0?, 0x0?, 0xe?)
	runtime/proc.go:398 +0xce fp=0xc0003678f8 sp=0xc0003678d8 pc=0x43e60e
runtime.netpollblock(0x47e978?, 0x4092a6?, 0x0?)
	runtime/netpoll.go:564 +0xf7 fp=0xc000367930 sp=0xc0003678f8 pc=0x4370b7
internal/poll.runtime_pollWait(0x7f58eb8cab40, 0x72)
	runtime/netpoll.go:343 +0x85 fp=0xc000367950 sp=0xc000367930 pc=0x468825
internal/poll.(*pollDesc).wait(0xc00044c000?, 0xc000126000?, 0x0)
	internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc000367978 sp=0xc000367950 pc=0x4ef447
internal/poll.(*pollDesc).waitRead(...)
	internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc00044c000, {0xc000126000, 0x1000, 0x1000})
	internal/poll/fd_unix.go:164 +0x27a fp=0xc000367a10 sp=0xc000367978 pc=0x4f073a
net.(*netFD).Read(0xc00044c000, {0xc000126000?, 0x4ef905?, 0x0?})
	net/fd_posix.go:55 +0x25 fp=0xc000367a58 sp=0xc000367a10 pc=0x5694c5
net.(*conn).Read(0xc00011a008, {0xc000126000?, 0x0?, 0xc0000d0518?})
	net/net.go:179 +0x45 fp=0xc000367aa0 sp=0xc000367a58 pc=0x577785
net.(*TCPConn).Read(0xc0000d0510?, {0xc000126000?, 0x0?, 0xc000371ac0?})
	<autogenerated>:1 +0x25 fp=0xc000367ad0 sp=0xc000367aa0 pc=0x589685
net/http.(*connReader).Read(0xc0000d0510, {0xc000126000, 0x1000, 0x1000})
	net/http/server.go:791 +0x14b fp=0xc000367b20 sp=0xc000367ad0 pc=0x6c422b
bufio.(*Reader).fill(0xc0000bc420)
	bufio/bufio.go:113 +0x103 fp=0xc000367b58 sp=0xc000367b20 pc=0x653de3
bufio.(*Reader).Peek(0xc0000bc420, 0x4)
	bufio/bufio.go:151 +0x53 fp=0xc000367b78 sp=0xc000367b58 pc=0x653f13
net/http.(*conn).serve(0xc000124000, {0x119a868, 0xc000487d40})
	net/http/server.go:2044 +0x75c fp=0xc000367fb8 sp=0xc000367b78 pc=0x6ca0dc
net/http.(*Server).Serve.func3()
	net/http/server.go:3086 +0x28 fp=0xc000367fe0 sp=0xc000367fb8 pc=0x6ce8a8
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000367fe8 sp=0xc000367fe0 pc=0x46e001
created by net/http.(*Server).Serve in goroutine 1
	net/http/server.go:3086 +0x5cb

goroutine 22 [IO wait]:
runtime.gopark(0x75?, 0xb?, 0x0?, 0x0?, 0xc?)
	runtime/proc.go:398 +0xce fp=0xc00036b8f8 sp=0xc00036b8d8 pc=0x43e60e
runtime.netpollblock(0x47e978?, 0x4092a6?, 0x0?)
	runtime/netpoll.go:564 +0xf7 fp=0xc00036b930 sp=0xc00036b8f8 pc=0x4370b7
internal/poll.runtime_pollWait(0x7f58eb8cad30, 0x72)
	runtime/netpoll.go:343 +0x85 fp=0xc00036b950 sp=0xc00036b930 pc=0x468825
internal/poll.(*pollDesc).wait(0xc0001c4180?, 0xc0001d5000?, 0x0)
	internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc00036b978 sp=0xc00036b950 pc=0x4ef447
internal/poll.(*pollDesc).waitRead(...)
	internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc0001c4180, {0xc0001d5000, 0x1000, 0x1000})
	internal/poll/fd_unix.go:164 +0x27a fp=0xc00036ba10 sp=0xc00036b978 pc=0x4f073a
net.(*netFD).Read(0xc0001c4180, {0xc0001d5000?, 0x4ef905?, 0x0?})
	net/fd_posix.go:55 +0x25 fp=0xc00036ba58 sp=0xc00036ba10 pc=0x5694c5
net.(*conn).Read(0xc0000962c0, {0xc0001d5000?, 0x0?, 0xc000487e38?})
	net/net.go:179 +0x45 fp=0xc00036baa0 sp=0xc00036ba58 pc=0x577785
net.(*TCPConn).Read(0xc000487e30?, {0xc0001d5000?, 0x0?, 0xc00036bac0?})
	<autogenerated>:1 +0x25 fp=0xc00036bad0 sp=0xc00036baa0 pc=0x589685
net/http.(*connReader).Read(0xc000487e30, {0xc0001d5000, 0x1000, 0x1000})
	net/http/server.go:791 +0x14b fp=0xc00036bb20 sp=0xc00036bad0 pc=0x6c422b
bufio.(*Reader).fill(0xc0001e0120)
	bufio/bufio.go:113 +0x103 fp=0xc00036bb58 sp=0xc00036bb20 pc=0x653de3
bufio.(*Reader).Peek(0xc0001e0120, 0x4)
	bufio/bufio.go:151 +0x53 fp=0xc00036bb78 sp=0xc00036bb58 pc=0x653f13
net/http.(*conn).serve(0xc0002ba000, {0x119a868, 0xc000487d40})
	net/http/server.go:2044 +0x75c fp=0xc00036bfb8 sp=0xc00036bb78 pc=0x6ca0dc
net/http.(*Server).Serve.func3()
	net/http/server.go:3086 +0x28 fp=0xc00036bfe0 sp=0xc00036bfb8 pc=0x6ce8a8
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00036bfe8 sp=0xc00036bfe0 pc=0x46e001
created by net/http.(*Server).Serve in goroutine 1
	net/http/server.go:3086 +0x5cb

goroutine 24 [IO wait]:
runtime.gopark(0x7?, 0xb?, 0x0?, 0x0?, 0xd?)
	runtime/proc.go:398 +0xce fp=0xc00036d8f8 sp=0xc00036d8d8 pc=0x43e60e
runtime.netpollblock(0x47e978?, 0x4092a6?, 0x0?)
	runtime/netpoll.go:564 +0xf7 fp=0xc00036d930 sp=0xc00036d8f8 pc=0x4370b7
internal/poll.runtime_pollWait(0x7f58eb8cac38, 0x72)
	runtime/netpoll.go:343 +0x85 fp=0xc00036d950 sp=0xc00036d930 pc=0x468825
internal/poll.(*pollDesc).wait(0xc0001c4280?, 0xc0002bd000?, 0x0)
	internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc00036d978 sp=0xc00036d950 pc=0x4ef447
internal/poll.(*pollDesc).waitRead(...)
	internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc0001c4280, {0xc0002bd000, 0x1000, 0x1000})
	internal/poll/fd_unix.go:164 +0x27a fp=0xc00036da10 sp=0xc00036d978 pc=0x4f073a
net.(*netFD).Read(0xc0001c4280, {0xc0002bd000?, 0x4ef905?, 0x0?})
	net/fd_posix.go:55 +0x25 fp=0xc00036da58 sp=0xc00036da10 pc=0x5694c5
net.(*conn).Read(0xc000096330, {0xc0002bd000?, 0x0?, 0xc000200338?})
	net/net.go:179 +0x45 fp=0xc00036daa0 sp=0xc00036da58 pc=0x577785
net.(*TCPConn).Read(0xc000200330?, {0xc0002bd000?, 0x0?, 0xc000375ac0?})
	<autogenerated>:1 +0x25 fp=0xc00036dad0 sp=0xc00036daa0 pc=0x589685
net/http.(*connReader).Read(0xc000200330, {0xc0002bd000, 0x1000, 0x1000})
	net/http/server.go:791 +0x14b fp=0xc00036db20 sp=0xc00036dad0 pc=0x6c422b
bufio.(*Reader).fill(0xc0001e01e0)
	bufio/bufio.go:113 +0x103 fp=0xc00036db58 sp=0xc00036db20 pc=0x653de3
bufio.(*Reader).Peek(0xc0001e01e0, 0x4)
	bufio/bufio.go:151 +0x53 fp=0xc00036db78 sp=0xc00036db58 pc=0x653f13
net/http.(*conn).serve(0xc0002ba1b0, {0x119a868, 0xc000487d40})
	net/http/server.go:2044 +0x75c fp=0xc00036dfb8 sp=0xc00036db78 pc=0x6ca0dc
net/http.(*Server).Serve.func3()
	net/http/server.go:3086 +0x28 fp=0xc00036dfe0 sp=0xc00036dfb8 pc=0x6ce8a8
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc00036dfe8 sp=0xc00036dfe0 pc=0x46e001
created by net/http.(*Server).Serve in goroutine 1
	net/http/server.go:3086 +0x5cb

goroutine 60 [IO wait]:
runtime.gopark(0x0?, 0xb?, 0x0?, 0x0?, 0xf?)
	runtime/proc.go:398 +0xce fp=0xc000508da0 sp=0xc000508d80 pc=0x43e60e
runtime.netpollblock(0x47e978?, 0x4092a6?, 0x0?)
	runtime/netpoll.go:564 +0xf7 fp=0xc000508dd8 sp=0xc000508da0 pc=0x4370b7
internal/poll.runtime_pollWait(0x7f58eb8caa48, 0x72)
	runtime/netpoll.go:343 +0x85 fp=0xc000508df8 sp=0xc000508dd8 pc=0x468825
internal/poll.(*pollDesc).wait(0xc00044c100?, 0xc000448011?, 0x0)
	internal/poll/fd_poll_runtime.go:84 +0x27 fp=0xc000508e20 sp=0xc000508df8 pc=0x4ef447
internal/poll.(*pollDesc).waitRead(...)
	internal/poll/fd_poll_runtime.go:89
internal/poll.(*FD).Read(0xc00044c100, {0xc000448011, 0x1, 0x1})
	internal/poll/fd_unix.go:164 +0x27a fp=0xc000508eb8 sp=0xc000508e20 pc=0x4f073a
net.(*netFD).Read(0xc00044c100, {0xc000448011?, 0x0?, 0x0?})
	net/fd_posix.go:55 +0x25 fp=0xc000508f00 sp=0xc000508eb8 pc=0x5694c5
net.(*conn).Read(0xc00011a0b8, {0xc000448011?, 0x0?, 0x0?})
	net/net.go:179 +0x45 fp=0xc000508f48 sp=0xc000508f00 pc=0x577785
net.(*TCPConn).Read(0x0?, {0xc000448011?, 0x0?, 0x0?})
	<autogenerated>:1 +0x25 fp=0xc000508f78 sp=0xc000508f48 pc=0x589685
net/http.(*connReader).backgroundRead(0xc000448000)
	net/http/server.go:683 +0x37 fp=0xc000508fc8 sp=0xc000508f78 pc=0x6c3df7
net/http.(*connReader).startBackgroundRead.func2()
	net/http/server.go:679 +0x25 fp=0xc000508fe0 sp=0xc000508fc8 pc=0x6c3d25
runtime.goexit()
	runtime/asm_amd64.s:1650 +0x1 fp=0xc000508fe8 sp=0xc000508fe0 pc=0x46e001
created by net/http.(*connReader).startBackgroundRead in goroutine 40
	net/http/server.go:679 +0xba

rax    0xc0000c6550
rbx    0xc0004f07f8
rcx    0xc0004f07f8
rdx    0xc0004f0788
rdi    0xc0000c6550
rsi    0xc001217638
rbp    0xc0004f0788
rsp    0x7f58977fdd98
r8     0xc00046d800
r9     0x0
r10    0x9ecd80
r11    0xffffffffffffffff
r12    0x1
r13    0x4124124124124000
r14    0xc0005024e0
r15    0x10
rip    0x0
rflags 0x10206
cs     0x33
fs     0x0
gs     0x0
```
The main change is that `ollama` does not call the `llama-cpp`'s executable on its own anymore but use their libraries. That's a major change from `0.1.17`. Any help is appreciated!
