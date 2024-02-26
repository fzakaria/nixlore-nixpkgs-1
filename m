From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:29:46 +0000
Message-ID: <289513.rc1503394548@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503394548
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,124 +15,134 @@
> [...]
>    # It's necessary to consistently use backendStdenv when building with CUDA support,
>    # otherwise we get libstdc++ errors downstream.
>    # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
>    effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +  inherit (lib) cmakeBool cmakeFeature optionals;
> +
> +   # apple_sdk is supposed to choose sane defaults, no need to handle isAarch64
> +  # separately

Can delete comment; this comment was composed with respect to an old version of flake.nix in the llama.cpp repository.
