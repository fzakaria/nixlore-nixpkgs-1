From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Thu, 08 Feb 2024 15:16:08 +0000
Message-ID: <285249.rc1483145430@nixpkgs.nixlore.dev>
In-Reply-To: <285249.patch.c62f7c21e997@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.patch.c62f7c21e997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1483145430
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -80,7 +80,8 @@ in buildPythonPackage {
>    postFixup = lib.optionalString stdenv.isLinux ''
>      addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
>  
> -    patchelf $out/${python.sitePackages}/torch/lib/libcudnn.so.8 --add-needed libcudnn_cnn_infer.so.8
> +    ls -al $out/${python.sitePackages}/torch/lib/
> +    # patchelf $out/${python.sitePackages}/torch/lib/libcudnn.so.8 --add-needed libcudnn_cnn_infer.so.8

Reminder:
