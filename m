From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 22:00:19 +0000
Message-ID: <367695.rc1978305166@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978305166
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
> @@ -6,72 +6,105 @@
> [...]
>      # We compile clang before rocm-device-libs, so patch it in afterwards
>      # Replace object version: https://github.com/ROCm/ROCR-Runtime/issues/166 (TODO: Remove on LLVM update?)
> -    substituteInPlace image/blit_src/CMakeLists.txt \
> -      --replace '-cl-denorms-are-zero' '-cl-denorms-are-zero --rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode' \
> -      --replace '-mcode-object-version=4' '-mcode-object-version=5'
> +    # substituteInPlace image/blit_src/CMakeLists.txt \
> +    #   --replace '-cl-denorms-are-zero' '-cl-denorms-are-zero --rocm-device-lib-path=${rocm-device-libs}/amdgcn/bitcode' \
> +    #   --replace '-mcode-object-version=4' '-mcode-object-version=5'

Can this be removed or is it still needed?
