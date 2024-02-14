From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 22:36:39 +0000
Message-ID: <288644.rc1490149730@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489977424@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489977424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1490149730
X-GitHub-Login: SomeoneSerge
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

cmake/rustc/cargo are "native" because they are to be executed on the build platform; rocm libraries are "buildInputs" because they are to be executed on the host platform (potentially different from the build platform)
