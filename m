From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Fri, 12 Jan 2024 23:22:39 +0000
Message-ID: <280572.rc1451023475@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1451023475
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "mlir";
> +  inherit version doCheck;
> +
> +  # Blank llvm dir just so relative path works
> +  src = runCommand "${pname}-src-${version}" {} ''
> +    mkdir -p "$out"
> +    cp -r ${monorepoSrc}/cmake "$out"
> +    cp -r ${monorepoSrc}/${pname} "$out"

```suggestion
    cp -r ${monorepoSrc}/mlir "$out"
```

This doesn't depend on `pname`. Imagine if `pname` is replaced by `"mlir-unwrapped"`.
