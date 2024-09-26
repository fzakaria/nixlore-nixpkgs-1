From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Thu, 26 Sep 2024 07:18:13 +0000
Message-ID: <343254.rc1776514050@nixpkgs.nixlore.dev>
In-Reply-To: <343254.rc1770693830@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev> <343254.rc1770693830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#discussion_r1776514050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -178,6 +186,32 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  #     ${patchelfCommand "mistralrs-bench"}
> +  #     ${patchelfCommand "mistralrs-server"}
> +  #   ''
> +  # );
> +  runtimeDependencies = lib.optionals cudaSupport [
> +    cudaPackages.libcublas
> +    cudaPackages.libcurand
> +  ];

> I guess `runtimeDependencies` is still not necessary, unless cuda libraries are loaded by dlopen

This works for the `cuda` lib but it still complains about `cublas`...
