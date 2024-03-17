From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sun, 17 Mar 2024 17:38:48 +0000
Message-ID: <296468.rc1527569293@nixpkgs.nixlore.dev>
In-Reply-To: <296468.rc1527551494@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.rc1527551494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527569293
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -37,6 +39,11 @@ stdenv.mkDerivation rec {
>      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)
>    '';
>  
> +  postPhases = lib.optionals rocmSupport [ "postPatchelf" ];
> +  postPatchelf = lib.optionals rocmSupport ''
> +    patchelf --add-rpath "${rocmPackages.rocm-smi}/lib" $out/bin/btop

Fixed :+1: 
For what its worth, `lib.getLib` resulted in the same output path as `rocmPackages.rocm-smi` is itself already a lib, i.e. does not produce a dedicated `lib` output
