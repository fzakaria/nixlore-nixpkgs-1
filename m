From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sun, 17 Mar 2024 17:47:54 +0000
Message-ID: <296468.rc1527571223@nixpkgs.nixlore.dev>
In-Reply-To: <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527571223
X-GitHub-Login: SomeoneSerge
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
> +    patchelf --add-rpath "${lib.getLib rocmPackages.rocm-smi}/lib" $out/bin/btop
> +  '';

Wait, this is `optionalString :: Bool -> String -> String` not `optionals :: Bool -> List -> List`
