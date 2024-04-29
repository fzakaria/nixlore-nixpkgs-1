From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:45:02 +0000
Message-ID: <307833.rc1583934346@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583934346
X-GitHub-Login: amarshall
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

Does it actually need all of xcode_14? Or was the `xcrun` sub above enough? Again…not sure if we should bother adding known-broken things.
