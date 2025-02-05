From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: git -> 21.0.0, init 20.1.0-rc1
Date: Wed, 05 Feb 2025 19:22:22 +0000
Message-ID: <378713.rc1943546900@nixpkgs.nixlore.dev>
In-Reply-To: <378713.rc1943537607@nixpkgs.nixlore.dev>
References: <378713@nixpkgs.nixlore.dev> <378713.rc1943537607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378713#discussion_r1943546900
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -58,8 +58,8 @@ stdenv'.mkDerivation (finalAttrs: {
>    outputs = [ "out" ] ++ (lib.optional isFullBuild "dev");
>  
>    postUnpack = lib.optionalString isFullBuild ''
> -    patchShebangs $sourceRoot/../$pname/hdrgen/yaml_to_classes.py
> -    chmod +x $sourceRoot/../$pname/hdrgen/yaml_to_classes.py
> +    patchShebangs $sourceRoot/../$pname/utils/hdrgen/main.py
> +    chmod +x $sourceRoot/../$pname/utils/hdrgen/main.py

It makes bisection complicated if there are intermediate commits that don't build.  Much better to avoid them where possible.
