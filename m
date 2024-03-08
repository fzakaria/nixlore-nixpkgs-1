From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cudaPackages.cutlass
Date: Fri, 08 Mar 2024 09:15:36 +0000
Message-ID: <289263.c1985329832@nixpkgs.nixlore.dev>
In-Reply-To: <289263@nixpkgs.nixlore.dev>
References: <289263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289263#issuecomment-1985329832
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another draft implementation example.
Cutlass itself is a header-only library, so installing it is not difficult.
However, running the test is a pain.

```nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
, cudaPackages ? {}
, python3
, addOpenGLRunpath
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "cutlass";
  version = "3.3.0";

  src = fetchFromGitHub {
    owner = "NVIDIA";
    repo = "cutlass";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-ZeGtSGxaoTZVMssEvYG8YEuiTNhbAl3x8pHiG1KohdA=";
  };

  nativeBuildInputs = [
    cmake
    cudaPackages.cuda_nvcc
    cudaPackages.cuda_cudart
    python3
  ];

  cmakeFlags = [
    "-DCUTLASS_ENABLE_HEADERS_ONLY=${if finalAttrs.finalPackage.doCheck then "OFF" else "ON"}"
  ] ++ lib.optionals finalAttrs.finalPackage.doCheck [
    "-DCUTLASS_ENABLE_GTEST_UNIT_TESTS=OFF"
    "-DCUTLASS_ENABLE_EXAMPLES=OFF"
    "-DCUTLASS_NVCC_ARCHS=86"
  ];

  nativeCheckInputs = [
    cudaPackages.libcurand
  ];

  doCheck = true;

  meta = with lib; {
    description = "CUDA Templates for Linear Algebra Subroutines";
    homepage = "https://github.com/NVIDIA/cutlass";
    changelog = "https://github.com/NVIDIA/cutlass/blob/${src.rev}/CHANGELOG.md";
    license = licenses.bsd3;
    maintainers = with maintainers; [ natsukium ];
    mainProgram = "cutlass";
    platforms = platforms.unix;
  };
})
```
