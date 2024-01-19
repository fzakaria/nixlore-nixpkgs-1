From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Vulkan 1.3.275
Date: Fri, 19 Jan 2024 08:17:16 +0000
Message-ID: <281591.c1899953569@nixpkgs.nixlore.dev>
In-Reply-To: <281591@nixpkgs.nixlore.dev>
References: <281591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281591#issuecomment-1899953569
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that b52d8522e53dd887e438f4d11bab610b0fbbc597 `spirv-headers: 1.3.268.0 -> 1.3.275.0` broke `spirv-llvm-translator` in `staging` and `staging-next` as:
```
$ nix build --no-link -f. spirv-llvm-translator -L
...
SPIRV-LLVM-Translator> [ 48%] Building CXX object lib/SPIRV/CMakeFiles/LLVMSPIRVLib.dir/SPIRVToLLVMDbgTran.cpp.o
SPIRV-LLVM-Translator> In file included from /build/source/lib/SPIRV/SPIRVInternal.h:45,
SPIRV-LLVM-Translator>                  from /build/source/lib/SPIRV/VectorComputeUtil.h:43,
SPIRV-LLVM-Translator>                  from /build/source/lib/SPIRV/VectorComputeUtil.cpp:39:
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/libSPIRV/SPIRVNameMapEnum.h: In member function 'void SPIRV::SPIRVMap<Ty1, Ty2, Identifier>::init() [with Ty1 = spv::Capability; Ty2 = std::__cxx11::basic_string<char>; Identifier = void]':
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/libSPIRV/SPIRVNameMapEnum.h:607:7: error: 'CapabilityLongConstantCompositeINTEL' was not declared in this scope
SPIRV-LLVM-Translator>   607 |   add(CapabilityLongConstantCompositeINTEL, "LongConstantCompositeINTEL");
SPIRV-LLVM-Translator>       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
