From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Sat, 23 Aug 2025 22:06:26 +0000
Message-ID: <424174.rc2296344207@nixpkgs.nixlore.dev>
In-Reply-To: <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev> <424174.patch.313223a967f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#discussion_r2296344207
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,73 +46,71 @@ let
> [...]
> +
> +    buildInputs = [ cuda-redist ];
> +
> +    cmakeFlags = [ (lib.cmakeFeature "COMPUTE_BACKEND" "cuda") ];
> +
> +    CUDA_HOME = "${cuda-native-redist}";
> +
> +    NVCC_PREPEND_FLAGS = [

Similarly consider updating to `env.NVCC_PREPEND_FLAGS`.
