From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Backport 271078 to staging 23.11
Date: Wed, 13 Dec 2023 21:54:24 +0000
Message-ID: <273040.rc1425924798@nixpkgs.nixlore.dev>
In-Reply-To: <273040.patch.e5d569fa2e15@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev> <273040.patch.e5d569fa2e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040#discussion_r1425924798
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix b/pkgs/development/libraries/nvidia-optical-flow-sdk/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation {
>      cp -R * $out/include
>    '';
>  
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +    echo $pname >> "$out/nix-support/include-in-cudatoolkit-root"
> +  '';
> +

This feels a tiny bit like magic -- is it possible to get the same effect by including the CUDA setup hook?
