From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-triton: update to v2.2.0 pass compiler and libcuda paths to runtime
Date: Sun, 03 Mar 2024 23:35:26 +0000
Message-ID: <292996.rc1510428795@nixpkgs.nixlore.dev>
In-Reply-To: <292996.rc1510278597@nixpkgs.nixlore.dev>
References: <292996@nixpkgs.nixlore.dev> <292996.rc1510278597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292996#discussion_r1510428795
X-GitHub-Login: SomeoneSerge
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

> It wants libcuda.so.1, I'm not sure where I need to look for it?

Libcuda depends on the (nvidia) kernel (module) that runs on the user's machine, so we don't link it through the nix store, we link it through `/run/opengl-driver/lib`: `${addDriverRunpath.driverLink}/lib`.

More specifically, we use the fake driver `${getLib cudaPackages.cuda_cudart}/lib/stubs` at build/link time, and `${addDriverRunpath.driverLink}/lib` at runtime. It's also important that at runtime we first try to `dlopen("libcuda.so", ...)` first, and only then `dlopen("/run/opengl-driver/lib/libcuda.so", ...)` because we want things to also work on FHS distributions and respect the optional `LD_LIBRARY_PATH`

> The cursed part is that build and runtime step are closely intermixed, but the build step doesn't have a way to provide some values for runtime.

Oh right, we should probably try to explicitly track the references retained at runtime.

> The CC variable read override is only enabled on cudaSupport, otherwise it doesn't try to call CC at runtime, and the build-time CC is enough (At least, I haven't experienced that with vLLM)

Do they not use `triton.common.build` at runtime for their jit/aot?
