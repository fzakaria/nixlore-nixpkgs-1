From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 07:54:42 +0000
Message-ID: <289108.rc1492076753@nixpkgs.nixlore.dev>
In-Reply-To: <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev> <289108.patch.30a7446a159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1492076753
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,50 +1,177 @@
> [...]
> +      rocmPackages.rocblas
> +      rocmPackages.rocsolver
> +      rocmPackages.rocsparse
> +      libdrm
> +    ])
> +    ++ (lib.optional cudaIsEnabled
> +      cudaPackages.cuda_cudart
> +    );

```suggestion
    buildInputs = lib.optionals rocmIsEnabled [
      rocmPackages.clr
      rocmPackages.hipblas
      rocmPackages.rocblas
      rocmPackages.rocsolver
      rocmPackages.rocsparse
      libdrm
    ] ++ lib.optionals cudaIsEnabled [
      cudaPackages.cuda_cudart
    ];
```
