From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Mon, 22 Jul 2024 18:13:06 +0000
Message-ID: <328258.rc1686954508@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683555693@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683555693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1686954508
X-GitHub-Login: cfhammill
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

ok thanks, that's really helpful - looks like it was missing a few packages, I think I got it to build without the toolkit or symlinkjoin. Will know in 45 minutes.
