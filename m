From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 23 Jul 2024 18:28:20 +0000
Message-ID: <329450.c2245957100@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2245957100
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Used this override. Maybe thats why.
> > Edit: I should checked changes in this pull request before commenting.
> > My mistake, sorry for disturbance.
>
> Pretty sure none of the changes are required for the kernel module build to work, so I'm at a loss with where your failure is coming from.

Hmm, looks like it's because I'm building linux kernel with stdenv clang17.

stdenv
```nix
{
  llvmPackages_17,
  patchelf,
  overrideCC,
  pkgs,
}: let
  noBintools = {
    bootBintools = null;
    bootBintoolsNoLibc = null;
  };
  hostLLVM = llvmPackages_17.override noBintools;
  buildLLVM = llvmPackages_17.override noBintools;

  mkLLVMPlatform = platform:
    platform
    // {
      linux-kernel =
        platform.linux-kernel
        // {
          makeFlags =
            (platform.linux-kernel.makeFlags or [])
            ++ [
              "LLVM=1"
              "LLVM_IAS=1"
              #"V=1" #to test if flags applied
              "CC=${buildLLVM.clangUseLLVM}/bin/clang"
              "LD=${buildLLVM.lld}/bin/ld.lld"
              "HOSTLD=${hostLLVM.lld}/bin/ld.lld"
              "AR=${buildLLVM.llvm}/bin/llvm-ar"
              "HOSTAR=${hostLLVM.llvm}/bin/llvm-ar"
              "NM=${buildLLVM.llvm}/bin/llvm-nm"
              "STRIP=${buildLLVM.llvm}/bin/llvm-strip"
              "OBJCOPY=${buildLLVM.llvm}/bin/llvm-objcopy"
              "OBJDUMP=${buildLLVM.llvm}/bin/llvm-objdump"
              "READELF=${buildLLVM.llvm}/bin/llvm-readelf"
              "HOSTCC=${hostLLVM.clangUseLLVM}/bin/clang"
              "HOSTCXX=${hostLLVM.clangUseLLVM}/bin/clang++"
            ];
        };
    };

  stdenv' = pkgs.overrideCC hostLLVM.stdenv hostLLVM.clangUseLLVM;
in
  stdenv'.override (old: {
    hostPlatform = mkLLVMPlatform old.hostPlatform;
    buildPlatform = mkLLVMPlatform old.buildPlatform;
    extraNativeBuildInputs = [hostLLVM.lld patchelf];
  })
  
```
I disabled my kernel override, set `boot.kernelPackages = pkgs.linuxPackages_xanmod_latest;` and it installing correctly with gcc and normal kernel.

Fixed this issue. Error was on my side.
