From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sat, 16 Nov 2024 18:58:25 +0000
Message-ID: <354969.rc1845198074@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1845198074
X-GitHub-Login: abysssol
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

I don't see how this could possibly do anything. `cudaPath` is a path that doesn't actually exist: it evaluates to `/nix/store/<hash>-cuda-merged`, but only `/nix/store/<hash>-cuda-merged-12` is a real path (the same applies with version 11).

It seems to me that `cudaToolkit` should be directly used here instead:  either `CUDA_PATH = "${cudaToolkit}";` or `CUDA_LIB_DIR = "${cudaToolkit}";` are more likely to do something useful. It may actually not be necessary at all, though: I tried removing `CUDA_PATH`, and `ollama-cuda` still built fine (though I don't know if it uses the GPU at runtime), so it may be that `cudaToolkit` has become entirely unnecessary and can be removed. Some testing by someone with an NVIDIA GPU would be required to confirm that.

I also don't understand why the major version was even added to `cudaToolkit`'s name in the first place. What benefit does that have?
