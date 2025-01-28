From: "gfsd3v" <gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.rocblas
Date: Tue, 28 Jan 2025 18:40:04 +0000
Message-ID: <376930.c2619789576@nixpkgs.nixlore.dev>
In-Reply-To: <376930@nixpkgs.nixlore.dev>
References: <376930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376930#issuecomment-2619789576
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I'm having the same issue, is that a workaround I can use for now?
```
...skipping...
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/KernelWriter.py", line 5286, in getKernelObjectAssemblyFile
    kernelSource = self.getKernelSource(kernel)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/KernelWriter.py", line 5139, in getKernelSource
    self.initKernel(kernel, tensorParametersA, tensorParametersB )
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/KernelWriterAssembly.py", line 694, in initKernel
    super(KernelWriterAssembly, self).initKernel(kernel, tPA, tPB)
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/KernelWriter.py", line 3833, in initKernel
    self.VectorWidthB = kernel["VectorWidthB"]
                        ~~~~~~^^^^^^^^^^^^^^^^
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/SolutionStructs.py", line 4629, in __getitem__
    return self._state[key]
           ~~~~~~~~~~~^^^^^
KeyError: 'VectorWidthB'
"""

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/bin/TensileCreateLibrary", line 43, in <module>
    TensileCreateLibrary()
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/TensileCreateLibrary.py", line 1366, in TensileCreateLibrary
    codeObjectFiles = writeSolutionsAndKernels(outputPath, CxxCompiler, None, solutions,
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/TensileCreateLibrary.py", line 524, in writeSolutionsAndKernels
    results = Common.ParallelMap(processKernelSource, kIter, "Generating kernels")
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3g0qsjvf88rw5bq4faih9irnzvzb16gc-python3.12-tensile-6.0.2/lib/python3.12/site-packages/Tensile/Parallel.py", line 87, in ParallelMap
    rv = Parallel(n_jobs=threadCount)(delayed(pcall)(function, a, params) for a, params in pargs)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 2007, in __call__
    return output if self.return_generator else list(output)
                                                ^^^^^^^^^^^^
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 1650, in _get_outputs
    yield from self._retrieve()
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 1754, in _retrieve
    self._raise_error_fast()
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 1789, in _raise_error_fast
    error_job.get_result(self.timeout)
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 745, in get_result
    return self._return_or_raise()
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5983z0gcij82c0p8k5zx5wb93am72nzs-python3.12-joblib-1.4.2/lib/python3.12/site-packages/joblib/parallel.py", line 763, in _return_or_raise
    raise self._result
KeyError: 'VectorWidthB'
make[2]: *** [library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/build.make:94: Tensile/library/TensileLibrary.dat] Error 1
make[1]: *** [CMakeFiles/Makefile2:270: library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
