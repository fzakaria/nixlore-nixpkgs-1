From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 06:51:16 +0000
Message-ID: <327437.rc1734091853@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734091853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13956,6 +13956,11 @@ self: super: with self; {
>  
>    scipy = callPackage ../development/python-modules/scipy { };
>  
> +  scipy-numpy_2 = self.scipy.override {
> +    numpy = numpy_2;
> +    pythran = pythran-numpy_2;
> +  };

Scipy too can choose a numpy version in runtime:

```
$ nix why-depends --all --precise nixpkgs#python312Packages.{scipy,numpy}
/nix/store/8sncr1c72aa0hjqkib0nycw1ylgjyb9a-python3.12-scipy-1.14.0
└───nix-support/propagated-build-inputs: …/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
    → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
```
