From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Sun, 17 Dec 2023 23:51:02 +0000
Message-ID: <275092.rc1429314761@nixpkgs.nixlore.dev>
In-Reply-To: <275092.patch.8db5a1a6b911@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev> <275092.patch.8db5a1a6b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#discussion_r1429314761
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcl/default.nix b/pkgs/development/libraries/pcl/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>      libXt
>    ]
>    ++ lib.optionals stdenv.isDarwin [ Cocoa AGL ]
> -  ++ lib.optionals withCuda [ cudatoolkit ];
> +  ++ lib.optionals withCuda [ cudaPackages.cuda_nvcc ];

`cuda_nvcc` should go in `nativeBuildInputs` (H'm, I'm even surprised this has worked for you with it in `buildInputs`)
