From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.polars: 1.7.1 -> 1.12.0
Date: Sat, 09 Nov 2024 01:41:43 +0000
Message-ID: <354656.rc1835199001@nixpkgs.nixlore.dev>
In-Reply-To: <354656.patch.b01d3ee0239c@nixpkgs.nixlore.dev>
References: <354656@nixpkgs.nixlore.dev> <354656.patch.b01d3ee0239c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354656#discussion_r1835199001
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -43,57 +73,229 @@ buildPythonPackage rec {
> [...]
> +  maturinBuildFlags = [
> +    "-m"
> +    "py-polars/Cargo.toml"
> +  ];
>  
> -  pythonImportsCheck = [ "polars" ];
> +  postInstall = ''
> +    # Move polars.abi3.so -> polars.so

Note for myself: test if this is actually necessary
