From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Sat, 13 Apr 2024 00:11:10 +0000
Message-ID: <271534.rc1563404279@nixpkgs.nixlore.dev>
In-Reply-To: <271534.rc1559857967@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.rc1559857967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1563404279
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -37,6 +46,15 @@ llvmPackages.stdenv.mkDerivation rec {
>      cp -r lib $out
>    '';
>  
> +  patches = [
> +    ./add_ldd_link.patch

This patch is sort of specific to nix as to have a way of finding the LLVM lld libs. I will try to push this upstream, but in the meantime I think this can stay here.

Will add an explanatory comment as well.
