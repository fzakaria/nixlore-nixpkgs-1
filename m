From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 06:52:01 +0000
Message-ID: <327437.rc1734092697@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734092697
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2521,6 +2521,10 @@ self: super: with self; {
>  
>    contourpy = callPackage ../development/python-modules/contourpy { };
>  
> +  contourpy-numpy_2 = contourpy.override {
> +    numpy = numpy_2;
> +  };

Same here:

```
$ nix why-depends --all --precise nixpkgs#python312Packages.{contourpy,numpy}
/nix/store/s9xsjvj4qldhkz70jznzd5kb5n40if64-python3.12-contourpy-1.2.1
└───nix-support/propagated-build-inputs: …/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
    → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
```
