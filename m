From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sun, 17 Mar 2024 22:29:08 +0000
Message-ID: <296468.rc1527628842@nixpkgs.nixlore.dev>
In-Reply-To: <296468.rc1527626795@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.rc1527626795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527628842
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
> +  postPatchelf = lib.optionalString rocmSupport ''
> +    patchelf --add-rpath "${lib.getLib rocmPackages.rocm-smi}/lib" $out/bin/btop

Or the other way around, remove all quotes as the quotes for the former (`--add-rpath`) are optional in the case of nix store paths.
