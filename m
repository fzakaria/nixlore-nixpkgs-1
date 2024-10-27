From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 22:50:16 +0000
Message-ID: <343246.rc1818200153@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1818199630@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1818199630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818200153
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,47 +53,55 @@ buildPythonPackage {
> [...]
> -        --replace "/usr/local/cuda/lib64" "${cuda-native-redist}/lib"
> -    '';
> +  # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
> +  # When `cudaSupport` is enabled, bypass this check and load the cuda library unconditionnally.
> +  # Indeed, in this case, only `libbitsandbytes_cuda124.so` is built. `libbitsandbytes_cpu.so` is not.
> +  # Also, hardcode the path to the previously built library instead of relying on
> +  # `get_cuda_bnb_library_path(cuda_specs)` which relies on `torch.cuda` too.
> +  #

oh oops, github's diff viewer showed there being an empty line between this and line 69. i misunderstood -- sorry for the noise!
