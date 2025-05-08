From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_12_9: init at 12.9.1
Date: Thu, 08 May 2025 15:54:21 +0000
Message-ID: <405286.rc2080005174@nixpkgs.nixlore.dev>
In-Reply-To: <405286.r2825623809@nixpkgs.nixlore.dev>
References: <405286@nixpkgs.nixlore.dev> <405286.r2825623809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405286#discussion_r2080005174
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/nvcc-compatibilities.nix b/pkgs/development/cuda-modules/nvcc-compatibilities.nix
> @@ -120,6 +120,15 @@ let
> [...]
>      };
> +
> +    # Added support for Clang 19
> +    # TODO: update to version-specific URL after the next version is released:
> +    # https://docs.nvidia.com/cuda/cuda-installation-guide-linux/#host-compiler-support-policy
> +    "12.9" = attrs."12.8" // {
> +      clangMaxMajorVersion = "19";
> +    };

Clang 19 is already used in 12.8

```suggestion
    # No changes from 12.8 to 12.9
    "12.9" = attrs."12.8";
```
