From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Sun, 03 Mar 2024 20:48:41 +0000
Message-ID: <292996.rc1510392606@nixpkgs.nixlore.dev>
In-Reply-To: <292996.rc1510278597@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev> <292996.rc1510278597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996#discussion_r1510392606
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -111,6 +112,11 @@ buildPythonPackage rec {
>      # Use our linker flags
>      substituteInPlace python/triton/common/build.py \
>        --replace '${oldStr}' '${newStr}'
> +    # triton/common/build.py will be called both on build, and sometimes in runtime. This is cursed.
> +    substituteInPlace python/triton/common/build.py \
> +      --replace 'os.getenv("TRITON_LIBCUDA_PATH")' '"${cudaPackages.cuda_cudart}/lib"'

> The environment variable says "libcuda" (the userspace driver), not "libcudart"? Is this a confusion on upstream's side?

It wants libcuda.so.1, I'm not sure where I need to look for it?

> Yes and this is intentional: isn't triton literally a tool for compiling kernels on the fly from some subset of python?

The cursed part is that build and runtime step are closely intermixed, but the build step doesn't have a way to provide some values for runtime.
It provides ptxas as third_party binary, but libcuda and etc are expecting that it is running with the same binaries as it built with, while this is not necessary true, as I'm sure some things there are not ABI-compatible. I see in 3.0.0 version the build process is making much more sense.

> Also, wasn't there an attempt to make CUDA stuff optional in triton? In that case we don't want to refer to backendStdenv but to the conditional stdenv (otherwise the cpu-only version pulls two different GCCs into the closure)

The CC variable read override is only enabled on cudaSupport, otherwise it doesn't try to call CC at runtime, and the build-time CC is enough (At least, I haven't experienced that with vLLM)
