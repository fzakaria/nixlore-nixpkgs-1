From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sat, 16 Nov 2024 22:57:49 +0000
Message-ID: <354969.rc1845255227@nixpkgs.nixlore.dev>
In-Reply-To: <354969.rc1845198074@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.rc1845198074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1845255227
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -133,11 +144,17 @@ goBuild {
>      lib.optionalAttrs enableRocm {
>        ROCM_PATH = rocmPath;
>        CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
> +      HIP_PATH = rocmPath;
>      }
> -    // lib.optionalAttrs enableCuda { CUDA_LIB_DIR = "${cudaToolkit}/lib"; };
> +    // lib.optionalAttrs enableCuda {
> +      CUDA_PATH = "${cudaPath}";

it is because of this https://github.com/ollama/ollama/blob/4759d879f2376ffb9b82f296e442ec8ef137f27b/llama/make/Makefile.cuda_v12#L8

in the nix store we have for example `/nix/store/gdph9rnz9b46c73rm7d20hxkk3m394kq-cuda-merged-12.2/ ` which will not match.

Why the makefile appends to CUDA_PATH is beyond my understanding... smh
