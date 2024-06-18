From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.color-operations: 0.1.3 -> 0.1.4
Date: Tue, 18 Jun 2024 00:52:47 +0000
Message-ID: <320527.rc1643590651@nixpkgs.nixlore.dev>
In-Reply-To: <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
References: <320527@nixpkgs.nixlore.dev> <320527.patch.235c5134de61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320527#discussion_r1643590651
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -42,6 +42,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "color_operations" ];
>  
> +  disabledTests = lib.optionals stdenv.isAarch64 [
> +    # AsserionError: assert -2.220446049250313e-16 >= 0
> +    "test_rgb2lch"

Would you be OK to [report this upstream](https://github.com/vincentsarago/color-operations/issues/new)?
