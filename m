From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 19:05:25 +0000
Message-ID: <343246.rc1818162057@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1818064889@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1818064889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818162057
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,47 +52,51 @@ buildPythonPackage {
> [...]
> -  buildInputs = lib.optionals torch.cudaSupport [ cuda-redist ];
> +  buildInputs = lib.optionals cudaSupport [ cuda-redist ];
> +
> +  preBuild =
> +    if cudaSupport then
> +      ''
> +        export NVCC_APPEND_FLAGS="-I${cuda-native-redist}/include -L${cuda-native-redist}/lib"
> +        cmake -DCMAKE_CXX_FLAGS="-I${cuda-native-redist}/include" -DCOMPUTE_BACKEND=cuda -S .

I was able to successfully rely on the cmake hook.
I still manually run `make` in the `preBuild` phase.
