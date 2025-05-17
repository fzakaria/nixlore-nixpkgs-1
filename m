From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Sat, 17 May 2025 11:08:11 +0000
Message-ID: <407665.rc2094094422@nixpkgs.nixlore.dev>
In-Reply-To: <407665.rc2093759917@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev> <407665.rc2093759917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#discussion_r2094094422
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv/default.nix b/pkgs/development/python-modules/uv/default.nix
> @@ -25,13 +24,13 @@ buildPythonPackage {
> [...]
> -    pkgs.cmake
>      installShellFiles
> -    pkg-config
>      rustPlatform.cargoSetupHook
>      rustPlatform.maturinBuildHook
>    ];
>  
> +  nativeCheckInputs = [ versionCheckHook ];

This in inherited from `pkgs.uv` at the start of the file
