From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Tue, 29 Oct 2024 19:29:41 +0000
Message-ID: <351627.rc1821420997@nixpkgs.nixlore.dev>
In-Reply-To: <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1821420997
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -49,31 +49,13 @@ buildPythonPackage rec {
> [...]
> -      ''
> -    );
> +  postFixup = ''
> +    chmod +x "$out/${python.sitePackages}/triton/backends/nvidia/bin/ptxas"
> +    substituteInPlace $out/${python.sitePackages}/triton/backends/nvidia/driver.py \
> +      --replace \
> +        'return [libdevice_dir, *libcuda_dirs()]' \
> +        'return [libdevice_dir, "${addDriverRunpath.driverLink}/lib", "${cudaPackages.cuda_cudart}/lib/stubs/"]'

Just pondering here: maybe an even smaller patch is to replace just `*libcuda_dirs()`. Should be safe since that syntax has to be in a list/tuple/function args or in a comment
