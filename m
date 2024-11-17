From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 17 Nov 2024 09:07:38 +0000
Message-ID: <354969.rc1845340365@nixpkgs.nixlore.dev>
In-Reply-To: <354969.rc1845198074@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.rc1845198074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1845340365
X-GitHub-Login: kaleocheng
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

Yes, the version information is currently hardcoded in the Makefile.

Regarding `CUDA_PATH`, it's still necessary as the logic in https://github.com/ollama/ollama/blob/v0.4.1/llama/Makefile#L16-L27 . Although you can successfully build `ollama-cuda` without explicitly setting it, you'll encounter missing runner issues at runtime. refer to the log in https://github.com/ollama/ollama/issues/7597#issuecomment-2466762267
```
...
Dynamic LLM libraries" runners="[cpu cpu_avx cpu_avx2]"
...
```
