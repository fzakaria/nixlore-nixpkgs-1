From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Sat, 20 Jul 2024 08:43:11 +0000
Message-ID: <328258.rc1685325394@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1685325394
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -62,51 +78,42 @@ buildPythonPackage rec {
> [...]
>        with cudaPackages;
>        [
> -        cuda_cudart # cuda_runtime.h, -lcudart
> -        cuda_cccl # <thrust/*>
> -        libcusparse # cusparse.h
> -        libcublas # cublas_v2.h
> +        cudatoolkit
> +        cuda_cudart.dev # cuda_runtime.h, -lcudart

.dev is selected automatically; .lib is propagated by .dev
