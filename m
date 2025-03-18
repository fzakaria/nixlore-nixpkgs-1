From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cusparselt: init at 0.7.1
Date: Tue, 18 Mar 2025 07:46:45 +0000
Message-ID: <390863.rc2000396217@nixpkgs.nixlore.dev>
In-Reply-To: <390863.patch.3016de24d1bc@nixpkgs.nixlore.dev>
References: <390863@nixpkgs.nixlore.dev> <390863.patch.3016de24d1bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390863#discussion_r2000396217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda-library-samples/generic.nix b/pkgs/development/cuda-modules/cuda-library-samples/generic.nix
> @@ -83,4 +96,50 @@ in
> [...]
> +        mkdir -p $out/bin
> +        cp matmul_example $out/bin/
> +        cp matmul_example_static $out/bin/
> +        runHook postInstall
> +      '';
> +
> +      CUDA_TOOLKIT_PATH = (lib.getLib cudatoolkit);
> +      CUSPARSELT_PATH = (lib.getLib cusparselt);

```suggestion
      CUDA_TOOLKIT_PATH = lib.getLib cudatoolkit;
      CUSPARSELT_PATH = lib.getLib cusparselt;
```
