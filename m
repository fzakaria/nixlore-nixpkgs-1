From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 11:13:26 +0000
Message-ID: <343246.rc1818064388@nixpkgs.nixlore.dev>
In-Reply-To: <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818064388
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -48,47 +52,51 @@ buildPythonPackage {
> [...]
>  
> -  buildInputs = lib.optionals torch.cudaSupport [ cuda-redist ];
> +  buildInputs = lib.optionals cudaSupport [ cuda-redist ];
> +
> +  preBuild =
> +    if cudaSupport then
> +      ''
> +        export NVCC_APPEND_FLAGS="-I${cuda-native-redist}/include -L${cuda-native-redist}/lib"

cudaSetupHook sets NVCC_APPEND_FLAGS too. Use `appendToVar` or `prependVar`
