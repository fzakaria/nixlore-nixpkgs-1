From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torch: Disable duplicate openmp inclusion
Date: Fri, 01 Aug 2025 17:22:03 +0000
Message-ID: <424873.rc2248491575@nixpkgs.nixlore.dev>
In-Reply-To: <424873.rc2248486104@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev> <424873.rc2248486104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873#discussion_r2248491575
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
> @@ -58,6 +58,12 @@ buildPythonPackage rec {
>      streamlit
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # AttributeError: module 'numpy' has no attribute 'float128' ==> not available on 64-bit Darwin

Ah, I mentioned "64-bit" to make it explicit that 64 != 128
