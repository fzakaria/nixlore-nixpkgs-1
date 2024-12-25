From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 25 Dec 2024 15:25:17 +0000
Message-ID: <367695.rc1897403873@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1897403873
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
> @@ -1,530 +1,815 @@
> [...]
> +      inherit rocmUpdateScript rocm-cmake clr;
> +      inherit (llvm) rocm-merged-llvm;
> +      stdenv = llvm.rocmClangStdenv;
>      };
>  
> -    rocm-opencl-runtime = symlinkJoin {
> -      name = "rocm-opencl-runtime-meta";
> +    # FIXME: we have compressed code objects now, may be able to skip two stages?

CCOB (compressed code object bundle) is on by default for composable_kernel for ROCm v6.2+, so yes no need for two-stage builds now.
