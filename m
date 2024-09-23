From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mistral-rs: fix cuda support
Date: Mon, 23 Sep 2024 00:46:49 +0000
Message-ID: <343254.rc1770693830@nixpkgs.nixlore.dev>
In-Reply-To: <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
References: <343254@nixpkgs.nixlore.dev> <343254.patch.0c507df09065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343254#discussion_r1770693830
X-GitHub-Login: Aleksanaa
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

```suggestion
```

Try this. I guess it's because `autoPatchelfHook` overrides rpath (`--set-rpath`) instead of prepending/appending (`--add-rpath`) it.

https://github.com/NixOS/nixpkgs/blob/122d20b8ba111b5b6d00e8a90431b4cadce097d6/pkgs/build-support/setup-hooks/auto-patchelf.py#L303-L307

But you already have these two in `buildInputs`, and it seems unneeded to add them to `runtimeDependencies` again, see `torch` as an example:

https://github.com/NixOS/nixpkgs/blob/122d20b8ba111b5b6d00e8a90431b4cadce097d6/pkgs/development/python-modules/torch/bin.nix#L45-L77
