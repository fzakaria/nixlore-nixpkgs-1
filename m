From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Fri, 07 Feb 2025 21:57:51 +0000
Message-ID: <380203.c2644203324@nixpkgs.nixlore.dev>
In-Reply-To: <380203@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#issuecomment-2644203324
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build errors in this update:

```
/tmp/nix-build-shader-slang-2025.5.drv-0/source/source/slang/slang-emit-spirv-ops.h:148:9: error: use of undeclared identifier 'SpvOpTypeCooperativeVectorNV'; did you mean 'SpvOpTypeCooperativeMatrixNV'?
  148 |         SpvOpTypeCooperativeVectorNV,
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         SpvOpTypeCooperativeMatrixNV
/nix/store/kc4hg35yrplyjgjcs5wkmps48f1qjqg3-spirv-headers-1.4.304.0/include/spirv/unified1/spirv.h:1965:5: note: 'SpvOpTypeCooperativeMatrixNV' declared here
 1965 |     SpvOpTypeCooperativeMatrixNV = 5358,
      |     ^
/tmp/nix-build-shader-slang-2025.5.drv-0/source/source/slang/slang-emit-spirv.cpp:1634:40: error: use of undeclared identifier 'SpvCapabilityCooperativeVectorNV'; did you mean 'SpvCapabilityCooperativeMatrixNV'?
 1634 |                 requireSPIRVCapability(SpvCapabilityCooperativeVectorNV);
      |                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                        SpvCapabilityCooperativeMatrixNV
/nix/store/kc4hg35yrplyjgjcs5wkmps48f1qjqg3-spirv-headers-1.4.304.0/include/spirv/unified1/spirv.h:1162:5: note: 'SpvCapabilityCooperativeMatrixNV' declared here
 1162 |     SpvCapabilityCooperativeMatrixNV = 5357,
      |
```

Depends on new enum values in spirv-headers that have not been released yet.
