From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:34:24 +0000
Message-ID: <289513.rc1503398279@nixpkgs.nixlore.dev>
In-Reply-To: <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.patch.03173009d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503398279
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -15,124 +15,134 @@
> [...]
> -    openblas
> -  ];
> +  buildInputs = optionals effectiveStdenv.isDarwin darwinBuildInputs
> +    ++ optionals cudaSupport cudaBuildInputs
> +    ++ optionals mpiSupport mpi
> +    ++ optionals openclSupport [ clblast ]
> +    ++ optionals rocmSupport rocmBuildInputs
> +    ++ optionals vulkanSupport vulkanBuildInputs;

Gorgeous.
