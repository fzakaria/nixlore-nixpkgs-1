From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 21:37:14 +0000
Message-ID: <408555.rc2098915965@nixpkgs.nixlore.dev>
In-Reply-To: <408555.rc2098577368@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev> <408555.rc2098577368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#discussion_r2098915965
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  #
> +  # Here we use opt for the AOT version.
> +  preConfigure = ''
> +    export FLASHINFER_ENABLE_AOT=1
> +    export TORCH_NVCC_FLAGS="--maxrregcount=64"
> +  '';
> +
> +  CUDA_HOME = "${cudaPackages.cudatoolkit}";

I added `CUDA_HOME` because I find this in their `setup.py`: https://github.com/flashinfer-ai/flashinfer/blob/main/setup.py#L151-L154

Now reading it again, I think as long as `nvcc` is in the `PATH`, everything should work. I'll try just adding `cuda_nvcc` to `nativeBuildInputs`.
