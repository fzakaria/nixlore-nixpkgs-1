From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.contourpy: fix cross compilation
Date: Thu, 18 Jul 2024 16:32:43 +0000
Message-ID: <328218.rc1683170623@nixpkgs.nixlore.dev>
In-Reply-To: <328218.patch.e5226da3636c@nixpkgs.nixlore.dev>
References: <328218@nixpkgs.nixlore.dev> <328218.patch.e5226da3636c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328218#discussion_r1683170623
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
> @@ -39,6 +40,12 @@ let
>        hash = "sha256-Qd6FC7SgFyC/BvOPWVkr2ZfKVMVAknLlidNRq3zcWU0=";
>      };
>  
> +    # prevent unnecessary references to the build python when cross compiling
> +    postPatch = ''
> +      substituteInPlace lib/contourpy/util/_build_config.py.in \
> +        --replace-fail '@python_path@' "${lib.getExe python}"

```suggestion
        --replace-fail '@python_path@' "${python.interpreter}"
```
