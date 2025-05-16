From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Fri, 16 May 2025 23:06:59 +0000
Message-ID: <407665.rc2093759917@nixpkgs.nixlore.dev>
In-Reply-To: <407665.patch.c185b63cd536@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev> <407665.patch.c185b63cd536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#discussion_r2093759917
X-GitHub-Login: GaetanLepage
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

```suggestion
  nativeCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
```
