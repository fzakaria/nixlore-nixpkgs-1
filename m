From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Wed, 03 Jul 2024 12:34:25 +0000
Message-ID: <323154.rc1664118762@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.039cf11847c9@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.039cf11847c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1664118762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -130,10 +127,14 @@ buildPythonPackage rec {
> [...]
>      ];
>  
> -  disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +  disabledTestPaths = [
> +    # Segmentation fault. See https://gist.github.com/zimbatm/e9b61891f3bcf5e4aaefd13f94344fba
> +    "tests/linalg_test.py"
> +  ]
> +  ++ (lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

```suggestion
  ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
```
