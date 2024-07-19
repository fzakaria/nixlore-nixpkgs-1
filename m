From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 09:43:38 +0000
Message-ID: <328258.rc1684133214@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683555693@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683555693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684133214
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -62,51 +78,42 @@ buildPythonPackage rec {
> [...]
>      (lib.optionals cudaSupport (
>        with cudaPackages;
>        [
> -        cuda_cudart # cuda_runtime.h, -lcudart
> -        cuda_cccl # <thrust/*>
> -        libcusparse # cusparse.h
> -        libcublas # cublas_v2.h
> +        cudatoolkit

Yes please let's not create more consumers for the merged toolkit
