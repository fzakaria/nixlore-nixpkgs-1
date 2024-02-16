From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 03:32:37 +0000
Message-ID: <289108.c1947703813@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947703813
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You could make it a conditional dependency that's only present if the platform is `aarch64-darwin`
> 
> @Samasaur1 I thought I already was by using `optional`/`optionalAttrs`? Could you give me an example of doing it right?

@abysssol you are correctly doing optional dependencies if the platform is Darwin, but I mean doing it specifically if the platform is Darwin on aarch64 (i.e., Apple Silicon). Like this:
```nix
  appleFrameworks = darwin.apple_sdk.frameworks;
  gpuBuildLibs = {
    buildInputs = (lib.optionals rocmIsEnabled [
      rocmPackages.clr
      rocmPackages.hipblas
      rocmPackages.rocblas
      rocmPackages.rocsolver
      rocmPackages.rocsparse
      libdrm
    ])
    ++ (lib.optional cudaIsEnabled
      cudaPackages.cuda_cudart
    )
    ++ (lib.optionals stdenv.isDarwin [
      appleFrameworks.Accelerate
      appleFrameworks.Metal
    ])
    ++ (lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
      appleFrameworks.MetalKit
      appleFrameworks.MetalPerformanceShaders
    ]);
  };
```

(I'm not sure if `MetalKit` should be on all Darwin builds, or just aarch64-darwin builds, since I don't have an x86_64-darwin machine to test on)
