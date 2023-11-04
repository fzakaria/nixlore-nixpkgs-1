From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Sat, 04 Nov 2023 08:06:18 +0000
Message-ID: <262690.rc1382353158@nixpkgs.nixlore.dev>
In-Reply-To: <262690.patch.45e8aec48305@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev> <262690.patch.45e8aec48305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#discussion_r1382353158
X-GitHub-Login: cdepillabout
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

> You mean I should add notes to the llvm-ffi package as released to Hackage? Would it help to add a default.nix file to the llvm-ffi Cabal package?

Ah, I just mean to add an explanation to this nix file:

```suggestion
    # Make sure llvm-ffi uses LLVM-16, since LLVM-16 is both the default in Nixpkgs, and the latest version that llvm-ffi supports.
    LLVM = pkgs.llvmPackages_16.libllvm;
```

I tried to condense the reasoning from https://github.com/NixOS/nixpkgs/pull/227424, but I'm not quite sure I fully understood it, so feel free to fix this comment if it should be explained differently!
