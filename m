From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbreak tts
Date: Sat, 21 Dec 2024 09:35:08 +0000
Message-ID: <366756.rc1894592219@nixpkgs.nixlore.dev>
In-Reply-To: <366756.patch.f34762ee91af@nixpkgs.nixlore.dev>
References: <366756@nixpkgs.nixlore.dev> <366756.patch.f34762ee91af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366756#discussion_r1894592219
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -49,31 +49,11 @@ buildPythonPackage rec {
> [...]
> -        substituteInPlace $out/${python.sitePackages}/triton/common/build.py \
> -          --replace '${oldStr}' '${newStr}'
> -      ''
> -    );
> +  postFixup = ''
> +    mkdir -p $out/${python.sitePackages}/triton/third_party/cuda/bin/
> +    cp -a ${cudaPackages.cuda_nvcc}/bin/ptxas $out/${python.sitePackages}/triton/third_party/cuda/bin/
> +    chmod +w $out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas

Does a symlink work here?

```suggestion
    mkdir -p $out/${python.sitePackages}/triton/third_party/cuda/bin/
    ln -s ${cudaPackages.cuda_nvcc}/bin/ptxas $out/${python.sitePackages}/triton/third_party/cuda/bin/
```

Otherwise


```suggestion
    install -m755 -D ${cudaPackages.cuda_nvcc}/bin/ptxas $out/${python.sitePackages}/triton/third_party/cuda/bin/ptxas
```
