From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Fri, 03 Jan 2025 22:37:29 +0000
Message-ID: <369956.rc1902215829@nixpkgs.nixlore.dev>
In-Reply-To: <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1902215829
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -1,28 +1,52 @@
> [...]
> +  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
> +in
> +effectiveStdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  # TODO(@connorbaker):
> +  # When strictDeps is enabled, `cuda_nvcc` is required as the argument to `--with-cuda` in `configureFlags` or else
> +  # configurePhase fails with `checking for cuda_runtime.h... no`.
> +  # This is odd, especially given `cuda_runtime.h` is provided by `cuda_cudart.dev`, which is already in `buildInputs`.

Offtopic: Maybe they compile a test program to "detect" cuda_runtime.h? 🙃
