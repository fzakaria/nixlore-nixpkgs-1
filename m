From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 17:08:43 +0000
Message-ID: <369956.rc1900433130@nixpkgs.nixlore.dev>
In-Reply-To: <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev> <369956.patch.7844184e59cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#discussion_r1900433130
X-GitHub-Login: SomeoneSerge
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

I don't quite understand how the former implies the latter?
