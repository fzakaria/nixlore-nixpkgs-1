From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Fri, 16 Aug 2024 13:04:58 +0000
Message-ID: <334996.rc1719815469@nixpkgs.nixlore.dev>
In-Reply-To: <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.patch.f2a4ee0a3e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1719815469
X-GitHub-Login: SomeoneSerge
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

nixfmt-rfc-style, but also maybe split into two parallel branches `cudaSupport` and `cudaSupport && isJetsonBuild` two avoid extra indent
