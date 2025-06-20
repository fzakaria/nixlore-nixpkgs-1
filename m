From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Fri, 20 Jun 2025 05:34:33 +0000
Message-ID: <417857.rc2158086905@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2158086905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  checkInputs = [
> +    ctestCheckHook
> +    openblas
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = [ "-DBUILD_TESTS=on" ];

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BUILD_TESTS" true)
  ];
```
