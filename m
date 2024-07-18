From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 18 Jul 2024 22:08:00 +0000
Message-ID: <328258.rc1683557149@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1683557149
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -145,7 +159,11 @@ buildPythonPackage rec {
> [...]
>      ];
>  
> -  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv_pkg;
> +  dontUseCmakeConfigure=true;
> +
> +  pythonRelaxDeps = true;
> +
> +  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;

shouldn't this be 
```
if cudaSupport then cudaPackages.backendStdenv else stdenv_pkg;
```
?
