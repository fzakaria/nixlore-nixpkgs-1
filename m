From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Thu, 23 Nov 2023 10:02:55 +0000
Message-ID: <267247.c1824107506@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1824107506
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last version is attempting to do what @SomeoneSerge suggested, by duplicating the logic of `autoAddOpenGLPatch` but in a separate setup hook so that 1. it's not included automatically for every package using `autoAddOpenGLPatch` and 2. we avoid the circular/bootstraping issue with `cuda_compat`, which can now be patched with `autoAddOpenGLPatch` without being patched with the cuda_compat hook.

Unfortunately, I get the following error:

```
error: build of '/nix/store/g8niakiybnrfpi99c9r8q1gy6blbkjjz-saxpy-unstable-2023-07-11.drv' on 'ssh-ng://nix@ubuntu-hetzner' failed: builder for '/nix/store/g8niakiybnrfpi99c9r8q1gy6blbkjjz-saxpy-unstable-2023-07-11.drv' failed with exit code 1;
       last 10 log lines:
       > Missing variable is:
       > _CMAKE_CUDA_WHOLE_FLAG
       > CMake Error at /nix/store/22615bbcycbnik75zy9jnzadm93xqg1b-cmake-3.27.7/share/cmake-3.27/Modules/CMakeDetermineCompilerABI.cmake:57 (try_compile):
       >   Failed to generate test project build system.
       > Call Stack (most recent call first):
       >   /nix/store/22615bbcycbnik75zy9jnzadm93xqg1b-cmake-3.27.7/share/cmake-3.27/Modules/CMakeTestCUDACompiler.cmake:19 (CMAKE_DETERMINE_COMPILER_ABI)
       >   CMakeLists.txt:2 (project)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/g8niakiybnrfpi99c9r8q1gy6blbkjjz-saxpy-unstable-2023-07-11.drv'.
```
