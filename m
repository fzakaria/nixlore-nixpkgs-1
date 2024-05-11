From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sat, 11 May 2024 15:02:24 +0000
Message-ID: <299830.rc1597461723@nixpkgs.nixlore.dev>
In-Reply-To: <299830.r2051218692@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev> <299830.r2051218692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1597461723
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    cudaPackages.cuda_nvcc
> +    git
> +    pkg-config
> +    python3
> +  ];

I think @Scrumplex missed this reference to `cudaPackages`:

```suggestion
  nativeBuildInputs = [
    cmake
    git
    pkg-config
    python3
  ] ++ lib.optionals cudaSupport [
    cudaPackages.cuda_nvcc
  ];
```
