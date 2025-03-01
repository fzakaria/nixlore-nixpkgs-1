From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Sat, 01 Mar 2025 09:04:12 +0000
Message-ID: <385706.rc1976369932@nixpkgs.nixlore.dev>
In-Reply-To: <385706.patch.9f9526053a98@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.patch.9f9526053a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r1976369932
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>    outputs = [ "out" ] ++ (lib.optional isFullBuild "dev");
>  
>    postUnpack = lib.optionalString isFullBuild ''
> +    chmod u+rw $sourceRoot/../$pname

This non-recursive chmod does not fix the build, because it does not affect the directory where patchShebangs is trying to add a temporary file.  Perhaps you want this?

```suggestion
    chmod +w $sourceRoot/../$pname/utils/hdrgen
```

Remember to test your changes!
