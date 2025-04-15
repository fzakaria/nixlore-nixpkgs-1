From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 15:16:26 +0000
Message-ID: <398653.rc2044884073@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2044884073
X-GitHub-Login: JohnRTitor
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

Instead of this, can we not have:

```nix
env.OCL_ICD_VENDORS = "${placeholder "out"}/etc/OpenCL/vendors";
```
