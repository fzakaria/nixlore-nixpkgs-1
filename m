From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Wed, 27 Dec 2023 09:55:18 +0000
Message-ID: <262690.rc1436893953@nixpkgs.nixlore.dev>
In-Reply-To: <262690.rc1382353158@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev> <262690.rc1382353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#discussion_r1436893953
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2657,7 +2657,7 @@ self: super: {
>    tomland = doJailbreak super.tomland;
>  
>    llvm-ffi = super.llvm-ffi.override {
> -    LLVM = pkgs.llvmPackages_13.libllvm;
> +    LLVM = pkgs.llvmPackages_16.libllvm;

I suggest the following comment:

llvm-ffi has no way to autodetect location and preferred version of installed LLVM.
Any auto-detection makes fixing worse if it fails.
So we go the manual way.
If the default version of LLVM and the latest supported version of llvm-ffi match, then llvm-ffi just uses this one.
If the two versions differ, we have two options:

1. Choose the latest LLVM version that is supported by llvm-ffi. That is, users installing
llvm-ffi related packages risk to install two LLVM versions.

2. Use NixOS' default LLVM version and tell llvm-ffi so via a Cabal flag. E.g. if NixOS' default
LLVM version would be 15, then you must declare: `llvm-ffi = enableCabalFlag "llvm1500" super.llvm-ffi;`

For now we have chosen option 1.
