From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: add libnvrtc to torch's runpath
Date: Sun, 09 Jun 2024 00:31:13 +0000
Message-ID: <315694.rc1632138084@nixpkgs.nixlore.dev>
In-Reply-To: <315694.patch.1aaf139d422f@nixpkgs.nixlore.dev>
References: <315694@nixpkgs.nixlore.dev> <315694.patch.1aaf139d422f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315694#discussion_r1632138084
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -97,6 +97,23 @@ buildPythonPackage {
>      addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
>    '';
>  
> +  # See https://github.com/NixOS/nixpkgs/issues/296179
> +  #
> +  # This is a quick hack to add `libnvrtc` to the runpath so that torch can find
> +  # it when it is needed at runtime.
> +  extraRunpaths = [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];

Aj, sorry I missed it in the previous round: this should be guarded behind `isLinux`, like the `buildInputs` are. Otherwise we'll try to evaluate the outPath for cuda_nvrtc on Darwin, which will fail


```suggestion
  extraRunpaths = lib.optionals stdenv.hostPlatform.isLinux [ "${lib.getLib cudaPackages.cuda_nvrtc}/lib" ];
