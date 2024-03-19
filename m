From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 19 Mar 2024 22:30:58 +0000
Message-ID: <287846.rc1531203852@nixpkgs.nixlore.dev>
In-Reply-To: <287846.rc1531058489@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.rc1531058489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1531203852
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix b/pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --replace "  spirv-mesa3d-" "" \
> +      --replace "  spirv64-mesa3d-" "" \
> +      --replace "NOT \''${t} MATCHES" \
> +        "NOT \''${ARCH} STREQUAL \"clspv\" AND NOT \''${ARCH} STREQUAL \"clspv64\" AND NOT \''${t} MATCHES"
> +  '';
> +
> +  checkTargets = [ ];
> +  isBroken = true; # ROCm 5.7.0 doesn't have IR/AttributeMask.h yet...?

I think so.

For all of those broken packages I have at least tried to build them, and if they have their own `src` checked if it is abandoned.

For this, besides the one missing header file, the build yells a lot about `CapabilityLongConstantCompositeINTEL`:
```
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/SPIRVReader.cpp:62:10: fatal error: llvm/IR/AttributeMask.h: No such file or directory
SPIRV-LLVM-Translator>    62 | #include "llvm/IR/AttributeMask.h"
SPIRV-LLVM-Translator>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~
SPIRV-LLVM-Translator> compilation terminated.
SPIRV-LLVM-Translator> make[2]: *** [lib/SPIRV/CMakeFiles/LLVMSPIRVLib.dir/build.make:314: lib/SPIRV/CMakeFiles/LLVMSPIRVLib.dir/SPIRVReader.cpp.o] Error 1
SPIRV-LLVM-Translator> make[2]: *** Waiting for unfinished jobs....
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/SPIRVWriter.cpp:5531:5: warning: multi-line comment [-Wcomment]
SPIRV-LLVM-Translator>  5531 |     // <id>ResTy Res<id> In<id> \
SPIRV-LLVM-Translator>       |     ^
SPIRV-LLVM-Translator> In file included from /build/source/lib/SPIRV/SPIRVInternal.h:45,
SPIRV-LLVM-Translator>                  from /build/source/lib/SPIRV/OCLUtil.h:42,
SPIRV-LLVM-Translator>                  from /build/source/lib/SPIRV/SPIRVToOCL20.cpp:40:
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/libSPIRV/SPIRVNameMapEnum.h: In member function 'void SPIRV::SPIRVMap<Ty1, Ty2, Identifier>::init() [with Ty1 = spv::Capability; Ty2 = std::__cxx11::basic_string<char>; Identifier = void]':
SPIRV-LLVM-Translator>   613 |   add(CapabilityLongConstantCompositeINTEL, "LongConstantCompositeINTEL");
SPIRV-LLVM-Translator>       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
SPIRV-LLVM-Translator> In file included from /build/source/lib/SPIRV/libSPIRV/SPIRVType.h:47,
SPIRV-LLVM-Translator>                  from /build/source/lib/SPIRV/SPIRVInternal.h:46:
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/libSPIRV/SPIRVEntry.h: In member function 'SPIRV::SPIRVCapVec SPIRV::SPIRVContinuedInstINTELBase<OC>::getRequiredCapability() const':
SPIRV-LLVM-Translator> /build/source/lib/SPIRV/libSPIRV/SPIRVEntry.h:911:19: error: 'CapabilityLongConstantCompositeINTEL' was not declared in this scope
SPIRV-LLVM-Translator>   911 |     return getVec(CapabilityLongConstantCompositeINTEL);
```
maybe that's related to https://github.com/KhronosGroup/SPIRV-LLVM-Translator/issues/2261
