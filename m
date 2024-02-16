From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 03:38:15 +0000
Message-ID: <289108.c1947707308@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947707308
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually I just checked in `nix repl` and given that `MetalKit` does *exist* on x86_64-darwin, I'm pretty sure it'd be required there too. so:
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
      appleFrameworks.MetalKit
    ])
    ++ (lib.optional (stdenv.isDarwin && stdenv.isAarch64)
      appleFrameworks.MetalPerformanceShaders
    );
  };
```
