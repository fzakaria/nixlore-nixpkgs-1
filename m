From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 09:43:47 +0000
Message-ID: <398653.rc2048611729@nixpkgs.nixlore.dev>
In-Reply-To: <398653.rc2044884073@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.rc2044884073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048611729
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -71,13 +72,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ocl-icd
>      spirv-tools
>      spirv-llvm-translator
>    ];
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  setupHook = ./setup-hook.sh;

SetupHook are used for those packages rely on pocl, not pocl itseft.
My first commit use env.OCL_ICD_VENDORS in pyopencl to be aware of the opencl backend which i am not satisfied with. Since a setupHook in pocl reduce the duplication for opencl related packages doing check.

Still adding env.OCL_ICD_VENDORS in pocl is neccessary for pocl running check itself.
