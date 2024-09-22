From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitsandbytes 0.43.1
Date: Sun, 22 Sep 2024 18:36:35 +0000
Message-ID: <342458.c2366910073@nixpkgs.nixlore.dev>
In-Reply-To: <342458@nixpkgs.nixlore.dev>
References: <342458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342458#issuecomment-2366910073
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the latest package installed:
```
{ buildPythonPackage
, cmake
, cudaPackages
, fetchFromGitHub
}:
with cudaPackages;
buildPythonPackage 
{ buildInputs = 
  [ libcublas
    libcusparse
  ];
  nativeBuildInputs =
  [ cmake
    cuda_nvcc
  ];
  pname = "bitsandbytes";
  preBuild = ''
    cd ..
    export NVCC_APPEND_FLAGS="-I${lib.getDev cuda_cccl}/include -I${lib.getDev cuda_cudart}/include -L${lib.getLib cuda_cudart}/lib -L${lib.getStatic cuda_cudart}/lib"
    cmake -DCMAKE_CXX_FLAGS="-I${lib.getDev cuda_cccl}/include -I${lib.getDev cuda_cudart}/include" -DCOMPUTE_BACKEND=cuda -B build . && cmake --build build
  '';
  src = fetchFromGitHub
  { owner = "TimDettmers";
    repo = "bitsandbytes";
    rev = "main";
    hash = "sha256-YOvbMEpRVrbie5mo+mHV9mkfVIbPGgIggR10GLveBgM=";
  };
  version = "0.44.0.dev0";
}
```

I found this helpful to work off of:
https://github.com/NixOS/nixpkgs/issues/224291
