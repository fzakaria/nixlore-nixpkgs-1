From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 06:50:11 +0000
Message-ID: <327437.rc1734090643@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734090643
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12910,6 +12910,10 @@ self: super: with self; {
>      inherit (pkgs.llvmPackages) openmp;
>    };
>  
> +  pythran-numpy_2 = self.pythran.override {
> +    numpy = numpy_2;
> +  };

And here OTH:

```
$ nix why-depends --all --precise nixpkgs#python312Packages.{pythran,numpy}
/nix/store/2gb5f7wh6pp3hxhvy16s9khp97b152a8-python3.12-pythran-0.15.0
└───bin/.pythran-config-wrapped: …3.12/site-packages','/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4/lib/pyt…
    bin/.pythran-wrapped: …3.12/site-packages','/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4/lib/pyt…
    bin/pythran: …':'}.PATH=${PATH/':''/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4/bin'':'…
    bin/pythran-config: …':'}.PATH=${PATH/':''/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4/bin'':'…
    nix-support/propagated-build-inputs: …ython3.12-gast-0.5.3 /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
    → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
```

Meaning that we could just `remove-references-to` numpy in the `pythran-config` script, and not propagate `numpy`. We could even go as far as to disallow references to `numpy`. This would allow anyone to choose their `numpy` when working with `pythran`.
