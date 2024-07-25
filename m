From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 21:14:09 +0000
Message-ID: <328258.rc1692135005@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692028420@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692028420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692135005
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -123,29 +131,38 @@ buildPythonPackage rec {
> [...]
>      ++ lib.optionals cudaSupport [
> -      pynvml
>        cupy
> +      pynvml
>      ];
>  
> -  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv_pkg;
> +  dontUseCmakeConfigure = true;

I'm away from my desk until next week so won't be able to move this until then. Feel free to push to this branch if you're inclined before then
