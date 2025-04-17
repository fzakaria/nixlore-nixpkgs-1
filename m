From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 11:45:59 +0000
Message-ID: <398653.rc2048777967@nixpkgs.nixlore.dev>
In-Reply-To: <398653.rc2044884073@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.rc2044884073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048777967
X-GitHub-Login: GaetanLepage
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

In what way does the `setupHook` affect the other packages? It seems only used locally? Am I missing something?

Also, why not using `env.OCL_ICD_VENDORS` instead of `export OCL_ICD_VENDORS` in `installCheckPhase`?
