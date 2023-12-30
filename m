From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1671 -> 1710
Date: Sat, 30 Dec 2023 06:39:55 +0000
Message-ID: <277451.c1872467104@nixpkgs.nixlore.dev>
In-Reply-To: <277451@nixpkgs.nixlore.dev>
References: <277451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277451#issuecomment-1872467104
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I tested with cuda enabled and got an error before the branch was merged
```
g the system configuration...
error: builder for '/nix/store/paschgz4wfy97isxgs80bbzv5azrwmhd-llama-cpp-1671.drv' fail
       last 25 log lines:
       >
       >   /nix/store/nhbf163gfzlvblfziv5yr0dh82gmsyp7-cudatoolkit-11.8.0/include/crt/ho
       >   error: #error -- unsupported GNU version! gcc versions later than 11 are
       >   not supported! The nvcc flag '-allow-unsupported-compiler' can be used to
       >   override this version check; however, using an unsupported host compiler
       >   may cause compilation failure or incorrect run time execution.  Use at your
       >   own risk.
       >
       >     132 | #error -- unsupported GNU version! gcc versions later than 11 are not
       >         |  ^~~~~
       >
       >   # --error 0x1 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/7jv075yvczy8n2g2zvrdq0bc5y6ymx1a-cmake-3.27.8/share/cmake-3.27/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/7jv075yvczy8n2g2zvrdq0bc5y6ymx1a-cmake-3.27.8/share/cmake-3.27/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/7jv075yvczy8n2g2zvrdq0bc5y6ymx1a-cmake-3.27.8/share/cmake-3.27/Modules/CMakeDetermineCUDACompiler.cmake:307 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:271 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/paschgz4wfy97isxgs80bbzv5azrwmhd-llama-cpp-1671.drv'.
```
I'm going to test again on this branch with cuda enbled today.
since the error has to do with gcc, I'm afraid it's going to be the same result.
I'm posting just in case someone has seen this before.
