From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 14:39:30 +0000
Message-ID: <328258.rc1684482396@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683557149@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683557149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684482396
X-GitHub-Login: cfhammill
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

sorry this was a merge fail, and great idea, will switch to using `@args`
