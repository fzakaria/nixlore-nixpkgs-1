From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: fix test
Date: Thu, 03 Jul 2025 03:29:03 +0000
Message-ID: <420937.c3030507807@nixpkgs.nixlore.dev>
In-Reply-To: <420937@nixpkgs.nixlore.dev>
References: <420937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420937#issuecomment-3030507807
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that nodejs_24 still cannot be built on aarch64-darwin.

https://hydra.nixos.org/build/301571979
```
not ok 3535 parallel/test-worker-nearheaplimit-deadlock
  ---
  duration_ms: 214.02200
  severity: crashed
  exitcode: -6
  stack: |-
    
    <--- Last few GCs --->
    
    [52496:0x140098000]        7 ms: Mark-Compact 1.3 (3.8) -> 1.3 (3.8) MB, pooled: 0 MB, 0.58 / 0.00 ms  (average mu = 0.527, current mu = 0.000) allocation failure; GC in old space requested
    [52496:0x140098000]        8 ms: Mark-Compact 1.3 (3.8) -> 1.3 (3.8) MB, pooled: 0 MB, 0.58 / 0.00 ms  (average mu = 0.374, current mu = 0.000) background allocation failure; GC in old space requested
    
    FATAL ERROR: CALL_AND_RETRY_LAST Allocation failed - JavaScript heap out of memory
    ----- Native stack trace -----
    
     1: 0x10053393c node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     2: 0x1007397c8 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     3: 0x1009d5a08 v8::internal::HeapAllocator::CollectAllAvailableGarbage(v8::internal::AllocationType) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     4: 0x1009ab810 v8::internal::FactoryBase<v8::internal::LocalFactory>::NewTrustedByteArray(int, v8::internal::AllocationType) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     5: 0x100ff8170 v8::internal::Handle<v8::internal::TrustedByteArray> v8::internal::baseline::BytecodeOffsetTableBuilder::ToBytecodeOffsetTable<v8::internal::LocalIsolate>(v8::internal::LocalIsolate*) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     6: 0x100ff8008 v8::internal::baseline::BaselineCompiler::Build() [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     7: 0x100ff5bec v8::internal::baseline::BaselineCompilerTask::Compile(v8::internal::LocalIsolate*) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     8: 0x100ff5ae8 v8::internal::baseline::BaselineBatchCompilerJob::Compile(v8::internal::LocalIsolate*) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
     9: 0x100ff58d0 v8::internal::baseline::ConcurrentBaselineCompiler::JobDispatcher::Run(v8::JobDelegate*) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
    10: 0x1016c0e08 v8::platform::DefaultJobWorker::Run() [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
    11: 0x1005bf6b4 node::(anonymous namespace)::PlatformWorkerThread(void*) [/private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/out/Release/node]
    12: 0x181b7ac0c _pthread_start [/usr/lib/system/libsystem_pthread.dylib]
    13: 0x181b75b80 thread_start [/usr/lib/system/libsystem_pthread.dylib]
  ...
```
Not sure whether this OOM is just due to a temporary lack of memory.
