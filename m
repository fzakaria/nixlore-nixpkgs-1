From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Thu, 12 Dec 2024 23:46:34 +0000
Message-ID: <360893.c2540230643@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2540230643
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, makes sense.

I compiled and ran the example in arch via distrobox and compared the comgr commands, there are some interesting differences.
Here's just the differences:

On Arch:
```
ActionKind: AMD_COMGR_ACTION_COMPILE_SOURCE_WITH_DEVICE_LIBS_TO_BC

Compilation Args:
--rocm-path=/tmp/comgr-5bec98/rocm
-Xclang
-mlink-builtin-bitcode-postopt

Driver Job Args:
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/opencl.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/ocml.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/ockl.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_daz_opt_off.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_unsafe_math_off.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_finite_only_off.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_correctly_rounded_sqrt_off.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_wavefrontsize64_off.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_isa_version_1030.bc
-mlink-builtin-bitcode
/tmp/comgr-5bec98/rocm/amdgcn/bitcode/oclc_abi_version_500.bc

-mlink-builtin-bitcode-postopt

Others Actions:

amd_comgr_do_action:
          ActionKind: AMD_COMGR_ACTION_LINK_BC_TO_BC
             IsaName: amdgcn-amd-amdhsa--gfx1030
             Options: "code_object_v5"
                Path: 
            Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
 Comgr Branch-Commit: makepkg-1e2c94795ee0
         LLVM Commit: 1e2c94795ee0d6ab8e2ff3035965a6b74e11b475
             Linking Bitcode: /tmp/comgr-d874ea/input/LLVM Binary
        ReturnStatus: AMD_COMGR_STATUS_SUCCESS
```

On Nix:
```
ActionKind: AMD_COMGR_ACTION_COMPILE_SOURCE_TO_BC

Compilation Args:
-nogpulib

Driver Job Args:
-nogpulib
-fcolor-diagnostics

-disable-llvm-verifier
-discard-value-names

Others Actions:

amd_comgr_do_action:
          ActionKind: AMD_COMGR_ACTION_ADD_DEVICE_LIBRARIES
             IsaName: amdgcn-amd-amdhsa--gfx1030
             Options: "code_object_v5"
                Path: 
            Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
        ReturnStatus: AMD_COMGR_STATUS_SUCCESS

amd_comgr_do_action:
          ActionKind: AMD_COMGR_ACTION_LINK_BC_TO_BC
             IsaName: amdgcn-amd-amdhsa--gfx1030
             Options: "code_object_v5"
                Path: 
            Language: AMD_COMGR_LANGUAGE_OPENCL_1_2
             Linking: LLVM Binary
             Linking: opencl_lib.bc
             Linking: ocml_lib.bc
             Linking: ockl_lib.bc
             Linking: oclc_isa_version_1030.bc
             Linking: oclc_correctly_rounded_sqrt_off_lib.bc
             Linking: oclc_daz_opt_off_lib.bc
             Linking: oclc_finite_only_off_lib.bc
             Linking: oclc_unsafe_math_off_lib.bc
             Linking: oclc_wavefrontsize64_off_lib.bc
             Linking: oclc_abi_version_500_lib.bc
        ReturnStatus: AMD_COMGR_STATUS_SUCCESS
```

It seems the two are using different methods for linking, no idea why though.
