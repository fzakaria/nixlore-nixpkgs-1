From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 09:44:43 +0000
Message-ID: <328258.rc1684134428@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683557149@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683557149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684134428
X-GitHub-Login: SomeoneSerge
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

Also remember that there's an alternative to `let ... in`, which is to rewrite the top-level args as `{ ... }@args:` and use `if cudaSupport then ... else args.stdenv`
