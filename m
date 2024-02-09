From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Fri, 09 Feb 2024 17:30:46 +0000
Message-ID: <285249.c1936316315@nixpkgs.nixlore.dev>
In-Reply-To: <285249@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#issuecomment-1936316315
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a new failure when building `torch` with
```
config = {
  allowUnfree = true;
  cudaSupport = true;
};
```

Looks like the patch you made @GaetanLepage doesn't work any more:

```
$ nix log /nix/store/3h86msbim7ziklba01gwf1gn5aizw71s-python3.11-torch-2.2.0.drv^*
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing auto-add-opengl-runpath-hook
Using autoAddOpenGLRunpathPhase
Sourcing setup-cuda-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/chpsb0nf5ik31gnrhyiy5g0dsh3ydjcm-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/version.txt
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/mv20hpf1x27afyzn4hlfz4bbx4dna8ln-fix-cmake-cuda-toolkit.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 1160 (offset 8 lines).
patching file cmake/public/cuda.cmake
Hunk #1 FAILED at 62.
1 out of 1 hunk FAILED -- saving rejects to file cmake/public/cuda.cmake.rej
patching file tools/setup_helpers/cmake.py
```

I also tried directly applying on my copy of the `pytorch` repo:

```
$ git apply ../nixpkgs/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
error: patch failed: cmake/public/cuda.cmake:62
error: cmake/public/cuda.cmake: patch does not apply
```

I did however get the patch to apply on commit [a6b452dfdcb484d5dfdbb577b74cecbd7021df2e](https://github.com/pytorch/pytorch/blob/a6b452dfdcb484d5dfdbb577b74cecbd7021df2e/cmake/public/cuda.cmake):
```
[daniel@laptop:~/Source/pytorch]$ git checkout a6b452dfdcb484d5dfdbb577b74cecbd7021df2e
Previous HEAD position was 93cea394dee CMake: Loosen CUDA consistency check (#113174)
HEAD is now at a6b452dfdcb [2/N] Enable Wunused-result, Wunused-variable and Wmissing-braces in torch targets (#110836)

[daniel@laptop:~/Source/pytorch]$ git apply ../nixpkgs/pkgs/development/python-modules/torch/fix-cmake-cuda-toolkit.patch
[daniel@laptop:~/Source/pytorch]$ echo $?
0
```

Have a great weekend anyway I probably won't get back to this until Monday,
