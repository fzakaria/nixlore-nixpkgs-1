From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: fix building with cudaSupport
Date: Thu, 27 Jun 2024 12:15:24 +0000
Message-ID: <322235.rc1657031760@nixpkgs.nixlore.dev>
In-Reply-To: <322235.rc1653500794@nixpkgs.nixlore.dev>
References: <322235@nixpkgs.nixlore.dev> <322235.rc1653500794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322235#discussion_r1657031760
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -71,7 +71,10 @@ buildPythonPackage {
>      ]
>    );
>  
> -  nativeBuildInputs = [ which ];
> +  nativeBuildInputs = [ which ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cuda_nvcc
> +    backendStdenv.cc

Ah, I forgot that you can overwrite `stdenv` like that. Fixed
