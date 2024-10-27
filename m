From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 11:25:45 +0000
Message-ID: <343246.rc1818066882@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1818066396@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1818066396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818066882
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,47 +52,51 @@ buildPythonPackage {
> [...]
> -    + lib.optionalString torch.cudaSupport ''
> -      substituteInPlace bitsandbytes/cuda_setup/main.py  \
> -        --replace "/usr/local/cuda/lib64" "${cuda-native-redist}/lib"
> -    '';
> +  # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
> +  # When `cudaSupport` is enabled, bypass this check and load the cuda library unconditionnally.
> +  # Indeed, in this case, only `libbitsandbytes_cuda124.so` is built. `libbitsandbytes_cpu.so` is not.
> +  # Also, hardcode the path to the previously built library instead of relying on

FWIW on our side we could actually make their presumably-inteded behaviour work, only at double the cost: we could just make the cuda-version depend on the cpu-version.

The question is, is the `xxxxx_cuXXX.so` library usable in absence of GPUs?
