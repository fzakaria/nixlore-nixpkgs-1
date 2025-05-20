From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 18:01:04 +0000
Message-ID: <408555.rc2098575567@nixpkgs.nixlore.dev>
In-Reply-To: <408555.patch.818b179bde1c@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev> <408555.patch.818b179bde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#discussion_r2098575567
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    cudaPackages.cudatoolkit

Please don't use `cudaPackages.cudatoolkit`, it's a giant `symlinkJoin` of a bunch of CUDA libraries. It's much better to specify the libraries the package actually needs.

```suggestion
    cudaPackages.cuda_nvcc
```

You'll likely need `cudaPackages.cuda_cudart` in `buildInputs`, as well.
