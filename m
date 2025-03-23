From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Sun, 23 Mar 2025 21:42:04 +0000
Message-ID: <392458.rc2009264303@nixpkgs.nixlore.dev>
In-Reply-To: <392458.patch.7687b836c96a@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev> <392458.patch.7687b836c96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#discussion_r2009264303
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -170,6 +172,10 @@ stdenv'.mkDerivation rec {
>      ]
>      ++ lib.optionals (!cudaSupport) [
>        (lib.cmakeBool "SUNSHINE_ENABLE_CUDA" false)
> +
> +    ]
> +    ++ lib.optionals (cudaSupport) [
> +      "-DCMAKE_CUDA_COMPILER=${(lib.getExe cudaPackages.cuda_nvcc)}"

I wonder if this is strictly needed -- for what it's worth, when building with this included, I get
```
-- The CUDA compiler identification is NVIDIA 12.4.131 with host compiler GNU 13.3.0
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- CUDA Compiler Version: 12.4.131
-- CUDA Architectures: 50;52;60;61;62;70;72;75;80;86;87;89;90
```

and without, I get
```
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - /nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc
-- Looking for a CUDA host compiler - /nix/store/npgifb317zzrf99pppxa51j0s4a1ha8y-gcc-wrapper-13.3.0/bin/c++
-- The CUDA compiler identification is NVIDIA 12.4.131 with host compiler GNU 13.3.0
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/m9xp0gz6a7hix8jkhqw9as0z7vn25cnl-cuda_nvcc-12.4.131/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- CUDA Compiler Version: 12.4.131
-- CUDA Architectures: 50;52;60;61;62;70;72;75;80;86;87;89;90
```

which makes it seem like it's able to detect `nvcc` just from it being in `nativeBuildInputs` without having to be explicit. 

If you end up needing it, might be worth using `lib.cmakeFeature` as in the flags above to follow the existing pattern.
