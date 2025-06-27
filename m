From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Fri, 27 Jun 2025 19:54:08 +0000
Message-ID: <420528.c3014217157@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3014217157
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these are the relevant bits:
```
Thread 16 Crashed:
0   libsystem_kernel.dylib        	       0x1911b65b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x1911f088c pthread_kill + 296
2   libsystem_c.dylib             	       0x1910f5860 abort + 124
3   libsystem_malloc.dylib        	       0x190ff61a8 malloc_vreport + 892
4   libsystem_malloc.dylib        	       0x190ff9d2c malloc_report + 64
5   libsystem_malloc.dylib        	       0x190ffe44c ___BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED + 32
6   godot.macos.editor.arm64      	       0x103e32dec spirv_cross::CompilerMSL::~CompilerMSL() + 132
7   godot.macos.editor.arm64      	       0x103e2487c RenderingDeviceDriverMetal::shader_compile_binary_from_spirv(VectorView<RenderingDeviceCommons::ShaderStageSPIRVData>, String const&) + 5460
8   godot.macos.editor.arm64      	       0x10686b000 ShaderRD::_compile_variant(unsigned int, ShaderRD::CompileData) + 1848
9   godot.macos.editor.arm64      	       0x10741f7bc WorkerThreadPool::_process_task(WorkerThreadPool::Task*) + 344
10  godot.macos.editor.arm64      	       0x107420254 WorkerThreadPool::_thread_function(void*) + 324
11  godot.macos.editor.arm64      	       0x106d46c4c Thread::callback(unsigned long long, Thread::Settings const&, void (*)(void*), void*) + 148
12  godot.macos.editor.arm64      	       0x106d4720c void* std::__1::__thread_proxy[abi:nn190107]<std::__1::tuple<std::__1::unique_ptr<std::__1::__thread_struct, std::__1::default_delete<std::__1::__thread_struct>>, void (*)(unsigned long long, Thread::Settings const&, void (*)(void*), void*), unsigned long long, Thread::Settings, void (*)(void*), void*>>(void*) + 52
13  libsystem_pthread.dylib       	       0x1911f0c0c _pthread_start + 136
14  libsystem_pthread.dylib       	       0x1911ebb80 thread_start + 8
```
```
godot.macos.editor.arm64(77421,0x16dc2f000) malloc: *** error for object 0x16dc2e8c0: pointer being freed was not allocated
godot.macos.editor.arm64(77421,0x16dc2f000) malloc: *** set a breakpoint in malloc_error_break to debug
```
This might be difficult to track down without using a debugger.
