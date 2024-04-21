From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 21 Apr 2024 03:06:11 +0000
Message-ID: <305300.rc1573558315@nixpkgs.nixlore.dev>
In-Reply-To: <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.patch.6aa41d8cca12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1573558315
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  env.TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" python3.pkgs.torch.cudaCapabilities}";
> +  cmakeFlags =
> +    [ "-DCMAKE_SKIP_RPATH=true" ]
> +    ++ lib.optionals cudaSupport [
> +      "-DGPU_RUNTIME=CUDA"
> +      "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}"
> +    ]
> +    ++ cmakeFlags;

```suggestion
  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
  
  env.TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" python3.pkgs.torch.cudaCapabilities;
  
  cmakeFlags = [ 
    (lib.cmakeBool "CMAKE_SKIP_RPATH" true) 
  ]
    ++ lib.optionals cudaSupport [
      (lib.cmakeFeature "GPU_RUNTIME" "CUDA")
      (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" cudaPackages.cudatoolkit)
    ]
    ++ cmakeFlags;
```
