From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sat, 07 Sep 2024 20:57:25 +0000
Message-ID: <340321.rc1748956509@nixpkgs.nixlore.dev>
In-Reply-To: <340321.rc1748715142@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev> <340321.rc1748715142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#discussion_r1748956509
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -150,23 +183,36 @@ buildPythonPackage rec {
> [...]
> +      CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
> +      VLLM_TARGET_DEVICE = "cuda";
> +    }
>      // lib.optionalAttrs rocmSupport {
>        # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
>        PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
>        ROCM_HOME = "${rocmPackages.clr}";
> +      VLLM_TARGET_DEVICE = "rocm";

You are right, done.
