From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: fix building with cudaSupport
Date: Tue, 25 Jun 2024 20:10:28 +0000
Message-ID: <322235.rc1653500794@nixpkgs.nixlore.dev>
In-Reply-To: <322235.patch.0c3b659e7709@nixpkgs.nixlore.dev>
References: <322235@nixpkgs.nixlore.dev> <322235.patch.0c3b659e7709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322235#discussion_r1653500794
X-GitHub-Login: SomeoneSerge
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

This might hide but not remove the newer gcc from the build closure; try https://github.com/NixOS/nixpkgs/issues/321572#issuecomment-2189880914
