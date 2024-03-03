From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Sun, 03 Mar 2024 23:41:41 +0000
Message-ID: <292996.rc1510430127@nixpkgs.nixlore.dev>
In-Reply-To: <292996.rc1510278597@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev> <292996.rc1510278597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996#discussion_r1510430127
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

> More specifically, we use the fake driver ${getLib cudaPackages.cuda_cudart}/lib/stubs at build/link time, and ${addDriverRunpath.driverLink}/lib at runtime. It's also important that at runtime we first try to dlopen("libcuda.so", ...) first, and only then dlopen("/run/opengl-driver/lib/libcuda.so", ...) because we want things to also work on FHS distributions and respect the optional LD_LIBRARY_PATH

I don't think we can achieve that with this code? It runs both at compile time, and at runtime...
Except by patching it in preInstall?..

> Do they not use triton.common.build at runtime for their jit/aot?

Not in vLLM on ROCm, I'm not sure about other projects using triton directly.
