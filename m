From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 18:44:11 +0000
Message-ID: <410209.rc2143399755@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143399755
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -1,94 +1,164 @@
> [...]
> -  patches = [
> -    # With Darwin SDK 11 we cannot include vecLib/cblas_new.h, this needs to wait for PR #229210
> -    # In the meantime, pretend Accelerate is not available and use blas/lapack instead.
> -    ./disable-accelerate.patch
> -  ];
> +    postPatch = ''
> +      substituteInPlace pyproject.toml \
> +        --replace-fail "nanobind==2.4.0" "nanobind>=2.4.0" \

```suggestion
        --replace-fail "nanobind==2.4.0" "nanobind>=2.4.0"
```
