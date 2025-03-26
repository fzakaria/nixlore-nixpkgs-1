From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Wed, 26 Mar 2025 23:22:57 +0000
Message-ID: <377785.rc2015123925@nixpkgs.nixlore.dev>
In-Reply-To: <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev> <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#discussion_r2015123925
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -435,7 +441,12 @@ buildPythonPackage rec {
> [...]
>        # https://github.com/pytorch/pytorch/blob/v1.11.0/setup.py#L17
> -      NIX_CFLAGS_COMPILE = "-Wno-error";
> +      NIX_CFLAGS_COMPILE =
> +        "-Wno-error"
> +        # fix build aarch64-linux build failure with GCC14
> +        + lib.optionalString (
> +          stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64
> +        ) " -Wno-error=incompatible-pointer-types";

```suggestion
      NIX_CFLAGS_COMPILE = toString (
        [
          "-Wno-error"
        ]
        # fix build aarch64-linux build failure with GCC14
        ++ lib.optionals (
          stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64
        ) [
          "-Wno-error=incompatible-pointer-types"
        ]);
```
