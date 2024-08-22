From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Thu, 22 Aug 2024 16:13:18 +0000
Message-ID: <336465.rc1727440986@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1726689365@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1726689365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1727440986
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1649,7 +1651,7 @@ mapAliases ({
>    openbsdCross = openbsd; # Added 2024-06-18
>  
>    # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
> -  llvmPackages_latest = llvmPackages_18;
> +  llvmPackages_latest = llvmPackages_19;

I thought it would be fine since `llvmPackages_latest` isn't really used for anything.
```
pkgs/top-level/aliases.nix:  libclc = llvmPackages_latest.libclc; # Added 2023-10-28
pkgs/top-level/aliases.nix:  llvmPackages_latest = llvmPackages_19;
pkgs/test/default.nix:        (filter (n: n != "llvmPackages_latest"))
```

Even libclc doesn't really do much.
```
pkgs/top-level/aliases.nix:  libclc = llvmPackages_latest.libclc; # Added 2023-10-28
pkgs/development/compilers/llvm/common/libclc/libclc-gnu-install-dirs.patch:--- a/libclc.pc.in
pkgs/development/compilers/llvm/common/libclc/libclc-gnu-install-dirs.patch:+++ b/libclc.pc.in
pkgs/development/compilers/llvm/common/libclc/libclc-gnu-install-dirs.patch: Name: libclc
pkgs/development/compilers/llvm/common/default.nix:      libclc = callPackage ./libclc.nix { };
pkgs/development/compilers/llvm/common/libclc.nix:  pname = "libclc";
pkgs/development/compilers/llvm/common/libclc.nix:    ./libclc/libclc-gnu-install-dirs.patch
pkgs/development/compilers/llvm/common/libclc.nix:  ] ++ lib.optional (lib.versionAtLeast release_version "19") ./libclc/find-program.patch;
pkgs/development/compilers/llvm/common/libclc.nix:        --replace 'COMMAND prepare_builtins' 'COMMAND ${buildLlvmTools.libclc.dev}/bin/prepare_builtins'
pkgs/development/compilers/llvm/common/libclc.nix:    homepage = "http://libclc.llvm.org/";
pkgs/development/libraries/mesa/default.nix:    llvmPackages.libclc
pkgs/development/rocm-modules/6/llvm/default.nix:  libclc = callPackage ./stage-3/libclc.nix { inherit rocmUpdateScript llvm clang; stdenv = rocmClangStdenv; };
pkgs/development/rocm-modules/6/llvm/stage-3/libclc.nix:  targetName = "libclc";
pkgs/development/rocm-modules/5/llvm/default.nix:  libclc = callPackage ./stage-3/libclc.nix { inherit rocmUpdateScript llvm clang; stdenv = rocmClangStdenv; };
pkgs/development/rocm-modules/5/llvm/stage-3/libclc.nix:  targetName = "libclc";
```
