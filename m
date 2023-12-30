From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sat, 30 Dec 2023 18:08:57 +0000
Message-ID: <277709.rc1438673284@nixpkgs.nixlore.dev>
In-Reply-To: <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438673284
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -17,30 +17,34 @@
> [...]
> +  (lib.count lib.id [openclSupport openblasSupport rocmSupport cudaSupport] == 1)
> +  "llama-cpp: exactly one  of openclSupport, openblasSupport, cudaSupport and rocmSupport should be enabled";
>  
>  let
> +  # It's necessary to consistently use backendStdenv when building with CUDA support,
> +  # otherwise we get libstdc++ errors downstream.
> +  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
>    cudatoolkit_joined = symlinkJoin {

The same comment about `cudatoolkit`
