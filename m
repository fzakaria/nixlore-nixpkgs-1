From: "mustafasegf" <mustafasegf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensycl: 0.9.4 -> 24.10.0
Date: Tue, 28 May 2024 15:09:30 +0000
Message-ID: <295845.c2135472953@nixpkgs.nixlore.dev>
In-Reply-To: <295845@nixpkgs.nixlore.dev>
References: <295845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295845#issuecomment-2135472953
X-GitHub-Login: mustafasegf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to update this with added 
```nix
  cmakeFlags = [
    "-DCLANG_INCLUDE_PATH=${llvmPackages_16.libclang.dev}/include"
    "-DFETCHCONTENT_SOURCE_DIR_LLVMSPIRVTRANSLATOR=${spirv-llvm-translator'.src}"
    "-DFETCHCONTENT_SOURCE_DIR_OCL-HEADERS=${opencl-headers.src}"
    "-DFETCHCONTENT_SOURCE_DIR_OCL-CXX-HEADERS=${opencl-clhpp.src}"
    "-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=${spirv-headers}"
    "-DBUILD_EXAMPLES=OFF"
    "-DBUILD_TESTS=OFF"
  ];
```

but the cmake run command to patch the spirv-llvm-translator and still download spirv-headers. I'll try to make a patch to make a derivation for spirv-llvm-translator and patch to remove cmake command to patch.
