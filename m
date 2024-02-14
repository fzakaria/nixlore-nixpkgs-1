From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 21:34:49 +0000
Message-ID: <288644.rc1490094444@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489977424@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489977424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1490094444
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/package.nix b/pkgs/by-name/zl/zluta/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rocmPackages.rocblas
> +    rocmPackages.hipblas
> +    rocmPackages.rocm-cmake
> +    rocmPackages.hipfft
> +    python3
> +    cargo
> +    rustc
> +    cmake

True. Apart from most of the rocmPackages, there are things that are only needed at build time. Though even for the rocm ones it might make sense to only have them as nativeBuildInputs and let the user decide which ones they want to have, as it depends on what they use zluda for afaik.
