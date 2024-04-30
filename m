From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 06:30:14 +0000
Message-ID: <307833.rc1584198457@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1583934346@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1583934346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584198457
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -23,14 +35,39 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      cmake
> +      python3
> +      ispc
> +    ]
> +    ++ lib.optional cudaSupport cudaPackages.cuda_nvcc
> +    ++ lib.optionals stdenv.isDarwin [ xcodebuild ]
> +    ++ lib.optionals appleMetalSupport [ darwin.xcode_14 ];

It needs the application `metal` which is (currently) only in `xcode` . See e.g. https://github.com/zed-industries/zed/discussions/7016
