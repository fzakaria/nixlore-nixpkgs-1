From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin linking issues
Date: Thu, 02 May 2024 11:21:17 +0000
Message-ID: <308504.rc1587470312@nixpkgs.nixlore.dev>
In-Reply-To: <308504.patch.e0b67e5e815d@nixpkgs.nixlore.dev>
References: <308504@nixpkgs.nixlore.dev> <308504.patch.e0b67e5e815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308504#discussion_r1587470312
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -31,6 +32,14 @@
> [...]
>  
> +  # Get rid of ${extra_libdir} (which ends up containing a path to circt-llvm.dev
> +  # in circt) so that we only have to remove the one fixed rpath.
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace llvm/llvm/cmake/modules/AddLLVM.cmake \
> +      --replace-fail 'set(_install_rpath "@loader_path/../lib''${LLVM_LIBDIR_SUFFIX}" ''${extra_libdir})' \
> +        'set(_install_rpath "@loader_path/../lib''${LLVM_LIBDIR_SUFFIX}")'
> +  '';

This (and the `-delete_rpath @loader_path/../lib` in postFixup) isn't needed for things to work, it just produces cleaner output (makes it so that there aren't any unused rpaths). Linux actually has the same problem, there's an unused $ORIGIN/../lib in the Linux version of circt's RUNPATH.
