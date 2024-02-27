From: "allrealmsoflife" <allrealmsoflife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cudaPackages.cutlass
Date: Tue, 27 Feb 2024 12:55:14 +0000
Message-ID: <289263.c1966485777@nixpkgs.nixlore.dev>
In-Reply-To: <289263@nixpkgs.nixlore.dev>
References: <289263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289263#issuecomment-1966485777
X-GitHub-Login: allrealmsoflife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm learning the Nix CUDA infrastructure to better comprehend TensorFlow's move to redist. I thought about packaging a cuda package to get my hands at something first. It's just a starter template. I guess what I mean to ask is what other sources I could study to better understand this build process and how it wires with cuda. I have been looking at `faiss/default.nix`, `torch/default.nix` and `nccl/default.nix`:

```nix
{ 
  cmake,
  cudaPackages,
  fetchFormGithub,
  lib,
}:

let 
  pname = "cutlass"
  version = "3.4.0";

in
stdenv.mkDerivation {
  inherit pname version;

  src = fetchFromGithub {
    owner = "NVIDIA";
    repo = "pname";
    rev = "v${version}";
    hash: "sha256-m/dQOifN86k/YJ+Ad6OBpq9ckuZ583d7n12SkNQr+9o="
  };  
  
  buildInputs = [ 
    cmake 
    cudatoolkit 
    gcc 
    python3 
  ] ++ lib.optional (cudnn != null) cudnn;

  preConfigure = ''
    export CUDACXX=${cudatoolkit}/bin/nvcc
  '';

  # Customize CMake flags
  cmakeFlags = [
    "-DCUTLASS_NVCC_ARCHS=90a"
    "-DCUTLASS_ENABLE_TESTS=OFF"
    "-DCUTLASS_UNITY_BUILD_ENABLED=ON"
  ];

  # Include more flags as needed, for example, to disable cuBLAS and cuDNN or target specific operations
  # "-DCUTLASS_ENABLE_CUBLAS=OFF"
  # "-DCUTLASS_ENABLE_CUDNN=OFF"

  buildPhase = ''
    cmake --build . -- -j$NIX_BUILD_CORES
  '';

  meta = with lib; {
    description = "CUDA Templates for Linear Algebra Subroutines and Solvers";
    homepage = "https://github.com/NVIDIA/cutlass";
    license =
    maintainers = 
    platforms =
  };
}
```
