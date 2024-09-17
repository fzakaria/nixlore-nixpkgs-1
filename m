From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_nvprof: missing nvprof.lib in rpath of nvprof and children processes
Date: Tue, 17 Sep 2024 14:09:10 +0000
Message-ID: <342553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342553
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nvprof cannot start and run GPU profiling because it needs libraries `libaccinj64.so.12.2` and `libcuinj64.so.12.2` which can be found in the `cudaPackages.cuda_nvprof.lib` output. `${cudaPackages.cuda_nvprof.lib}/lib` is missing from the binary rpath and `$ORIGIN` makes ld.so search for these librairies in the `cudaPackages.cuda_nvprof.bin` output, the libraries are never found and the profiling fails.

I tried to debug as much as I could but even if i add  `${cudaPackages.cuda_nvprof.lib}/lib` to the rpath of nvprof with patchelf, nvprof starts but no profiling is done. I don't know precisely the internals of nvprof, the only workaround I found was to add  `${cudaPackages.cuda_nvprof.lib}/lib` to LD_LIBRARY_PATH.

I don't know if this is expected behaviour. If it is, feel free to close the issue but maybe documenting this would help. I'm sorry if I haven't done enough research before creating this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run nvprof with GPU profiling `nvprof ./a.out`
2. nvprof will fail with the following:
```
======== Warning: unable to locate profiling library, GPU profiling skipped
======== Error: unable to locate OpenACC profiling library libaccinj64.so.12.2.
======== Make sure the CUDA toolkit is properly installed.
```

### Expected behavior
nvprof should run and profile the given program. The expected behaviour can be achieved in a devShell with the following hook:
```sh
export LD_LIBRARY_PATH=${cudaPackages.cuda_nvprof.lib}/lib:$LD_LIBRARY_PATH
```

Example:
```
[2024-09-17 15:55:51.349] [info] Runnging GPU mode with (w=4800,h=3200,niter=100).
==2427538== NVPROF is profiling process 2427538, command: ./build/mandel -m GPU
[2024-09-17 15:55:52.722] [info] Output saved in output.png.
==2427538== Profiling application: ./build/mandel -m GPU
==2427538== Profiling result:
            Type  Time(%)      Time     Calls       Avg       Min       Max  Name
 GPU activities:   96.66%  20.436ms         1  20.436ms  20.436ms  20.436ms  [CUDA memcpy DtoH]
                    3.34%  706.67us         1  706.67us  706.67us  706.67us  mykernel(char*, int, int, unsigned long)
      API calls:   89.52%  191.09ms         1  191.09ms  191.09ms  191.09ms  cudaMallocPitch
                   10.10%  21.553ms         1  21.553ms  21.553ms  21.553ms  cudaMemcpy2D
                    0.15%  325.45us         1  325.45us  325.45us  325.45us  cudaLaunchKernel
                    0.12%  252.78us       114  2.2170us     167ns  91.046us  cuDeviceGetAttribute
                    0.09%  196.21us         1  196.21us  196.21us  196.21us  cudaFree
                    0.01%  21.021us         1  21.021us  21.021us  21.021us  cuDeviceGetName
                    0.01%  14.518us         1  14.518us  14.518us  14.518us  cuDeviceGetPCIBusId
                    0.00%  4.8170us         1  4.8170us  4.8170us  4.8170us  cuDeviceGetUuid
                    0.00%  1.9150us         3     638ns     244ns  1.1150us  cuDeviceGetCount
                    0.00%  1.2210us         2     610ns     226ns     995ns  cuDeviceGet
                    0.00%     836ns         1     836ns     836ns     836ns  cuDeviceTotalMem
                    0.00%     658ns         1     658ns     658ns     658ns  cudaPeekAtLastError
                    0.00%     455ns         1     455ns     455ns     455ns  cuModuleGetLoadingMode
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@connorbaker
@samuela
@SomeoneSerge

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.20240824.2527da1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/h95427cj0sswxq6k6v9qhhwnimgnhwhp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342553
