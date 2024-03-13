From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: rename, replace with a symlinkJoin
Date: Wed, 13 Mar 2024 22:27:40 +0000
Message-ID: <295655.c1995998859@nixpkgs.nixlore.dev>
In-Reply-To: <295655@nixpkgs.nixlore.dev>
References: <295655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295655#issuecomment-1995998859
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is what I've been using on Jetsons:

```nix
self.symlinkJoin rec {
  name = "cudatoolkit";
  version = cudaSelf.cudaVersion;

  paths = with cudaSelf; [
    cuda_cccl
    cuda_cudart
    cuda_cuobjdump
    cuda_cupti
    cuda_cuxxfilt
    cuda_documentation
    cuda_gdb
    cuda_nvcc
    cuda_nvdisasm
    cuda_nvml_dev
    cuda_nvprune
    cuda_nvrtc
    cuda_nvtx
    cuda_sanitizer_api
    cuda_profiler_api
    libcublas
    libcufft
    libcurand
    libcusolver
    libcusparse
    libnpp
  ];

  passthru = {
    inherit (cudaSelf.backendStdenv) cc;
  } // self.lib.genAttrs
    [ "lib" ]
    (output: self.symlinkJoin {
      name = "${name}-${output}";
      inherit version;

      paths = map (self.lib.getOutput output) paths;
    });
}
```
