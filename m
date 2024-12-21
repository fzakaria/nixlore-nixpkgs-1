From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: Fix 12/13/14 build
Date: Sat, 21 Dec 2024 22:20:55 +0000
Message-ID: <366355.rc1894696003@nixpkgs.nixlore.dev>
In-Reply-To: <366355.patch.3fdf224de26f@nixpkgs.nixlore.dev>
References: <366355@nixpkgs.nixlore.dev> <366355.patch.3fdf224de26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366355#discussion_r1894696003
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -60,6 +61,17 @@ let
>      src = src';
>      sourceRoot = "${src.name}/llvm";
>  
> +    postPatch = ''
> +      (
> +        cd ../clang
> +        chmod u+rwX -R .
> +        for p in ${toString clangPatches}

I'm allergic to `toString` as a mechanism of forming bash arrays. I see it's quite common across nixpkgs, though.
