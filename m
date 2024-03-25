From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Mon, 25 Mar 2024 17:50:05 +0000
Message-ID: <298567.rc1537999012@nixpkgs.nixlore.dev>
In-Reply-To: <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.patch.a2529c11a5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1537999012
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -91,9 +93,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = optionals effectiveStdenv.isDarwin darwinBuildInputs
>      ++ optionals cudaSupport cudaBuildInputs
> -    ++ optionals mpiSupport mpi
> +    ++ optionals mpiSupport [ mpi ]

This change looks good (and supports @drupol's claim that `optional` vs. `optionals` distinction leads to errors.)

I only use `llama-cpp` with `cuda` and so don't have the understanding to experiment with the BLAS ecosystem.
