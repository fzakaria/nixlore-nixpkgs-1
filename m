From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Fri, 05 Jan 2024 09:36:22 +0000
Message-ID: <278777.rc1442669120@nixpkgs.nixlore.dev>
In-Reply-To: <278777.patch.9be716fb75bc@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev> <278777.patch.9be716fb75bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777#discussion_r1442669120
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -53,7 +53,7 @@ final: _: {
>    autoAddCudaCompatRunpathHook =
>      final.callPackage
>        (
> -        {makeSetupHook, cuda_compat}:
> +        {makeSetupHook, cuda_compat ? throw "autoAddCudaCompatRunpathHook: No cuda_compat for CUDA ${final.cudaMajorMinorVersion}" }:

So to make sure I understand correctly, it's ok to use `throw` here because we do want to prevent Ofborg from evaluating the hook on platforms that don't support `cuda_compat`? Or should this be an abort as well?
