From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 11:16:03 +0000
Message-ID: <343246.rc1818064889@nixpkgs.nixlore.dev>
In-Reply-To: <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818064889
X-GitHub-Login: SomeoneSerge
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

This is normally done in `confgiurePhase` which `pkgs.cmake` in `nativeBuildInputs` would set automatically. Istead of specifying the `-D` flags in here, maybe move them to the nix attrset as `cmakeFlags` so the hook passes them on as a bash variable. If for some reason you choose not to use the hook but to call cmake yourself, reimplement the `flagsArray=(...) ; concatTo ...` functionality from the hook. The cmake hook respects `dontUseCMake....Directory` flag and you can pass `-S .` in `cmakeFlags` too
