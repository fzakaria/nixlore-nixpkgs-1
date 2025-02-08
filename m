From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: fix build
Date: Sat, 08 Feb 2025 07:55:24 +0000
Message-ID: <380003.rc1947525420@nixpkgs.nixlore.dev>
In-Reply-To: <380003.patch.fb5865b24f35@nixpkgs.nixlore.dev>
References: <380003@nixpkgs.nixlore.dev> <380003.patch.fb5865b24f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380003#discussion_r1947525420
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -105,7 +105,9 @@ buildPythonPackage rec {
>      (lib.cmakeBool "PXR_BUILD_PYTHON_DOCUMENTATION" withDocs)
>      (lib.cmakeBool "PXR_BUILD_USDVIEW" withUsdView)
>      (lib.cmakeBool "PXR_BUILD_USD_TOOLS" withTools)
> -    (lib.cmakeBool "PXR_ENABLE_MATERIALX_SUPPORT" true)
> +    (lib.cmakeBool "PXR_BUILD_IMAGING" true)
> +    (lib.cmakeBool "PXR_BUILD_OPENIMAGEIO_PLUGIN" true)
> +    (lib.cmakeBool "PXR_ENABLE_MATERIALX_SUPPORT" (!stdenv.hostPlatform.isDarwin))

is there a specific reason to not include `MATERIALX` in darwin?
