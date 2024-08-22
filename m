From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Thu, 22 Aug 2024 01:17:18 +0000
Message-ID: <334996.rc1726018396@nixpkgs.nixlore.dev>
In-Reply-To: <334996.rc1719815469@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.rc1719815469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1726018396
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -93,7 +95,8 @@ buildPythonPackage {
>    build-system = [
>      distutils
>      wheel
> -  ] ++ lib.optionals cudaSupport [ addDriverRunpath ];
> +  ] ++ lib.optionals cudaSupport ([ addDriverRunpath ]
> +    ++ lib.optionals cudaPackages.cudaFlags.isJetsonBuild [ cudaPackages.autoAddCudaCompatRunpath ]);

Done
