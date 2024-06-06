From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Thu, 06 Jun 2024 12:37:58 +0000
Message-ID: <316919.c2152303240@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2152303240
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also failed building ollama on NixOS 24.05 at `github:NixOS/nixpkgs/805a384895c696f802a9bf5bf4720f37385df547` with

```
{
  services.ollama = {
    enable = true;
    acceleration = "rocm";
  };
}
```

resulted

```
building '/nix/store/7phv832r2c0sixvnbcvmhc3913b9s4kj-rocblas-6.0.2.drv'...
error: builder for '/nix/store/7phv832r2c0sixvnbcvmhc3913b9s4kj-rocblas-6.0.2.drv' failed with exit code 2;
       last 10 log lines:
       >     error_job.get_result(self.timeout)
       >   File "/nix/store/raw069rzbym4851fb09r1m4ps02gjgy3-python3.11-joblib-1.4.0/lib/python3.11/site-packages/joblib/parallel.py", line 745, in get_result
       >     return self._return_or_raise()
       >            ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/raw069rzbym4851fb09r1m4ps02gjgy3-python3.11-joblib-1.4.0/lib/python3.11/site-packages/joblib/parallel.py", line 763, in _return_or_raise
       >     raise self._result
       > OSError: [Errno 28] No space left on device
       > make[2]: *** [library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/build.make:1635: Tensile/library/TensileLibrary_Type_HS_HPA_Contraction_l_Ailk_Bljk_Cijk_Dijk_gfx906.dat] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:230: library/src/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/7phv832r2c0sixvnbcvmhc3913b9s4kj-rocblas-6.0.2.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/f6ayxd7fa3lpc5ljghgn5v9j7zg0zyhy-ollama-0.1.38.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1bfh2gzhj2x5fw052djkr0j0522dldrz-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wi6pcfwbfiafk842m5sdq6wq7h3sy601-ollama-0.1.38_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxbycm93rd8919mvphn925iawr6g16xh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6fchpys894y7z19zvd2wdj4kyqqnrss1-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0gqrxfsyklri1slh56vl768bznnigh89-nixos-system-t8-24.05.20240601.b3b2b28.drv' failed to build
```

[rocblas.log](https://github.com/user-attachments/files/15620138/rocblas.log)

while I have 27G disk space on root partition before building.
