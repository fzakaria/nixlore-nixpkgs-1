From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.symengine: fix build
Date: Tue, 21 May 2024 19:27:57 +0000
Message-ID: <313188.rc1608855364@nixpkgs.nixlore.dev>
In-Reply-To: <313188.patch.a3ca2bbfc4bf@nixpkgs.nixlore.dev>
References: <313188@nixpkgs.nixlore.dev> <313188.patch.a3ca2bbfc4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313188#discussion_r1608855364
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -21,26 +26,38 @@ buildPythonPackage rec {
> [...]
> +    SymEngine_DIR = "${symengine}";
> +  };
> +
> +  patches = [
> +    # Distutils has been removed in python 3.12
> +    # See https://github.com/symengine/symengine.py/pull/478
> +    (fetchpatch {
> +      url = "https://github.com/symengine/symengine.py/pull/478/commits/e72006d5f7425cd50c54b22766e0ed4bcd2dca85.patch";

```suggestion
      name = "no-distutils.patch";
      url = "https://github.com/symengine/symengine.py/pull/478/commits/e72006d5f7425cd50c54b22766e0ed4bcd2dca85.patch";
```
