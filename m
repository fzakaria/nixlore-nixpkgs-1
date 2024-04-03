From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 03 Apr 2024 04:45:40 +0000
Message-ID: <298388.rc1548905307@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545512477@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545512477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1548905307
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
> @@ -34,6 +35,19 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      name = "Extend-Tensile-HIP-ISA-compatibility.patch";
> +      url = "https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f.patch";
> +      hash = "sha256-d+fVf/vz+sxGqJ96vuxe0jRMgbC5K6j5FQ5SJ1e3Sl8=";
> +    })
> +    (fetchpatch {
> +      name = "Don-t-copy-file-twice-in-copyStaticFiles.patch";
> +      url = "https://github.com/GZGavinZhao/Tensile/commit/9e14d5a00a096bddac605910a0e4dfb4c35bb0d5.patch";

In the original rocBLAS recipe, Tensile was rewrapped because `# Tensile REALLY wants to write to the nix directory if we include it normally`. More precisely, during setup phase, Tensile copies the C++ headers it provides into the build directory of rocBLAS. Then, during build phase, Tensile copies it again. _However_, for some reason, despite that it is copying the same file, copying would fail with permission error during build phase but not setup phase. I'm very confused by why this happens, but I've logged the copy commands and verified that it is indeed copying the same file. This patch basically let Tensile only copy the headers if source and destination have different contents. So yes, this check is specifically for nixpkgs to allow us not needing to rewrap Tensile when building `rocblas`.
