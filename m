From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Tue, 25 Mar 2025 03:57:51 +0000
Message-ID: <392458.rc2011253770@nixpkgs.nixlore.dev>
In-Reply-To: <392458.rc2009264303@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev> <392458.rc2009264303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#discussion_r2011253770
X-GitHub-Login: illustris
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

Yes, it looks like cmake is able to detect nvcc without this flag. This flag can be dropped.
