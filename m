From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Sat, 20 Jul 2024 08:41:36 +0000
Message-ID: <328258.rc1685324944@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683555693@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683555693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1685324944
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

It seems to have worked without the symlinkJoin before,so it should
