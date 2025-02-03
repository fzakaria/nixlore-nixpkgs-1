From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Mon, 03 Feb 2025 14:31:55 +0000
Message-ID: <376814.c2631169466@nixpkgs.nixlore.dev>
In-Reply-To: <376814@nixpkgs.nixlore.dev>
References: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814#issuecomment-2631169466
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the VM test is also failing similarly on master, and that one is using a FOSS demo project:
```
machine # [Loader] <Info> emulator.cpp:Emulator:55: Starting shadps4 emulator v0.5.1 WIP
machine # [Loader] <Info> emulator.cpp:Emulator:56: Revision GITDIR-NOTFOUND
machine # [Loader] <Info> emulator.cpp:Emulator:57: Branch GIT-NOTFOUND
machine # [Loader] <Info> emulator.cpp:Emulator:58: Description GIT-NOTFOUND
machine # [Config] <Info> emulator.cpp:Emulator:60: General LogType: async
machine # [Config] <Info> emulator.cpp:Emulator:61: General isNeo: false
machine # [Config] <Info> emulator.cpp:Emulator:62: GPU isNullGpu: false
machine # [Config] <Info> emulator.cpp:Emulator:63: GPU shouldDumpShaders: false
machine # [Config] <Info> emulator.cpp:Emulator:64: GPU vblankDivider: 1
machine # [Config] <Info> emulator.cpp:Emulator:65: Vulkan gpuId: -1
machine # [Config] <Info> emulator.cpp:Emulator:66: Vulkan vkValidation: false
machine # [Config] <Info> emulator.cpp:Emulator:67: Vulkan vkValidationSync: false
machine # [Config] <Info> emulator.cpp:Emulator:68: Vulkan vkValidationGpu: false
machine # [Config] <Info> emulator.cpp:Emulator:69: Vulkan crashDiagnostics: false
machine # [Config] <Info> emulator.cpp:Emulator:70: Vulkan hostMarkers: false
machine # [Config] <Info> emulator.cpp:Emulator:71: Vulkan guestMarkers: false
machine # [Config] <Info> emulator.cpp:Emulator:72: Vulkan rdocEnable: false
machine # [Kernel.Vmm] <Info> address_space.cpp:Impl:421: System managed virtual memory region: 0x400000 - 0x7ffffbfff
machine # [Kernel.Vmm] <Info> address_space.cpp:Impl:424: System reserved virtual memory region: 0x7ffffc000 - 0xfffffffff
machine # [Kernel.Vmm] <Info> address_space.cpp:Impl:427: User virtual memory region: 0x1000000000 - 0x10fffffffff
machine # [Kernel.Vmm] <Info> memory.cpp:MemoryManager:31: Usable memory address space: 1087_GB
machine # [Common.Filesystem] <Critical> trp.cpp:Extract:47: Game sce_sys directory doesn't exist
machine # [Loader] <Error> emulator.cpp:Run:133: Couldn't extract trophies
machine # [Loader] <Info> emulator.cpp:Run:148: Game id: BREW00086 Title: OpenOrbis PNG Sample
machine # [Loader] <Info> emulator.cpp:Run:151: Fw: 0x0 App Version: 1.02
(finished: must succeed: xdotool mousemove 40 60 click 1, in 0.14 seconds)
machine: waiting for Entering draw loop... to appear on console
machine # [  370.975846] .shadps4-wrappe[1095]: segfault at 0 ip 0000000000000000 sp 00007ff43c8ce178 error 14 likely on CPU 0 (core 0, socket 0)
machine # [  370.977051] Code: Unable to access opcode bytes at 0xffffffffffffffd6.
machine # [  370.868470] systemd-coredump[1098]: Process 998 (.shadps4-wrappe) of user 0 terminated abnormally with signal 11/SEGV, processing...
```
