From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 23 Dec 2024 18:24:02 +0000
Message-ID: <367695.c2560131655@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2560131655
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not knowing much about the rocm stack, mainly here as i am using btop with rocm support enabled.

I receive the following error when compiling `rocm-smi` on a nixpkgs on recent master including this PR.
```log
rocm-smi> [ 24%] Building CXX object oam/CMakeFiles/oam.dir/__/src/rocm_smi_power_mon.cc.o
rocm-smi> [ 27%] Building CXX object oam/CMakeFiles/oam.dir/__/src/rocm_smi_utils.cc.o
rocm-smi> clang++clang++: : warning: warning: -Wl,-z,noexecstack: 'linker' input unused [-Wunused-command-line-argument]-Wl,-z,noexecstack: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> 
rocm-smi> clang++clang++: : warning: warning: -Wl,-znoexecheap: 'linker' input unused [-Wunused-command-line-argument]-Wl,-znoexecheap: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> 
rocm-smi> clang++clang++: : warning: warning: -Wl,-z,relro: 'linker' input unused [-Wunused-command-line-argument]-Wl,-z,relro: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> 
rocm-smi> clang++clang++: : warning: warning: -Wl,-z,now: 'linker' input unused [-Wunused-command-line-argument]-Wl,-z,now: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> 
rocm-smi> clang++: warning: -Wl,-z,noexecstack: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> clang++: warning: -Wl,-znoexecheap: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> clang++: warning: -Wl,-z,relro: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> clang++: warning: -Wl,-z,now: 'linker' input unused [-Wunused-command-line-argument]
rocm-smi> warning: warning: warning: unknown warning option '-Wtrampolines' [-Wunknown-warning-option]unknown warning option '-Wtrampolines' [-Wunknown-warning-option]unknown warning option '-Wtrampolines' [-Wunknown-warning-option]
rocm-smi> 
rocm-smi> 
rocm-smi> /build/source/src/rocm_smi_power_mon.cc:44:10: fatal error: 'cassert' file not found
rocm-smi>    44 | #include <cassert>
rocm-smi>       |          ^~~~~~~~~
rocm-smi> /build/source/src/rocm_smi_monitor.cc:46:10: fatal error: 'algorithm' file not found
rocm-smi>    46 | #include <algorithm>
rocm-smi>       |          ^~~~~~~~~~~
rocm-smi> /build/source/src/rocm_smi_utils.cc:54:10: fatal error: 'algorithm' file not found
rocm-smi>    54 | #include <algorithm>
rocm-smi>       |          ^~~~~~~~~~~
rocm-smi> 1 warning and 1 error generated.
rocm-smi> make[2]: *** [oam/CMakeFiles/oam.dir/build.make:121: oam/CMakeFiles/oam.dir/__/src/rocm_smi_power_mon.cc.o] Error 1
rocm-smi> 1 warning and 1 error generated.
rocm-smi> make[2]: *** [oam/CMakeFiles/oam.dir/build.make:107: oam/CMakeFiles/oam.dir/__/src/rocm_smi_monitor.cc.o] Error 1
rocm-smi> 1 warning and 1 error generated.
rocm-smi> make[2]: *** [oam/CMakeFiles/oam.dir/build.make:135: oam/CMakeFiles/oam.dir/__/src/rocm_smi_utils.cc.o] Error 1
rocm-smi> make[1]: *** [CMakeFiles/Makefile2:226: oam/CMakeFiles/oam.dir/all] Error 2
rocm-smi> make: *** [Makefile:156: all] Error 2

```
