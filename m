From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 20:22:29 +0000
Message-ID: <369956.rc1900456075@nixpkgs.nixlore.dev>
In-Reply-To: <369956.rc1900433130@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.rc1900433130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900456075
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
> @@ -1,28 +1,51 @@
> [...]
> +  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
> +in
> +effectiveStdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  # TODO: The M4 file requires a unified CUDA installation and doesn't support splayed outputs:
> +  # https://github.com/openucx/ucc/blob/0c0fc21559835044ab107199e334f7157d6a0d3d/config/m4/cuda.m4
> +  # Enabling strictDeps will break the build when CUDA is enabled.
> +  strictDeps = false;

Good point! I need to reword it. 
Something is going on I don’t fully understand with `strictDeps`. When it is disabled, `configurePhase` succeeds and when it is enabled, `configurePhase` fails.
I believe it succeeds due to the non-separation of build/host dependencies, but need to find out whether that’s substantiated.
