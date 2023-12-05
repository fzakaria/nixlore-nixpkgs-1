From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Tue, 05 Dec 2023 19:11:39 +0000
Message-ID: <272063.rc1416166416@nixpkgs.nixlore.dev>
In-Reply-To: <272063.patch.37ec2cb6b173@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev> <272063.patch.37ec2cb6b173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#discussion_r1416166416
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh
> @@ -55,8 +58,9 @@ setupCUDAToolkitCompilers() {
>  
>      # CMake's enable_language(CUDA) runs a compiler test and it doesn't account for
>      # CUDAToolkit_ROOT. We have to help it locate libcudart
> -    if [[ -z "${nvccDontPrependCudartFlags-}" ]] ; then
> -        export NVCC_APPEND_FLAGS+=" -L@cudartLib@/lib -L@cudartStatic@/lib -I@cudartInclude@/include"
> +    local cudartFlags="@cudartFlags@"
> +    if [[ -z "${nvccDontPrependCudartFlags-}" ]] && [[ -n "\${cudartFlags:-}" ]] ; then

How is `"\${cudartFlags:-}"` interpreted (if it is) given `$` is escaped? I would think that this test always evaluates to false because there's no string interpolation happening and it's not empty.
