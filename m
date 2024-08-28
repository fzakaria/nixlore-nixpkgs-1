From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 06:52:54 +0000
Message-ID: <327437.rc1734093631@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734093631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7456,6 +7456,10 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
>      ghostscript = pkgs.ghostscript_headless;
>    };
> +  matplotlib-numpy_2 = matplotlib.override {
> +    numpy = numpy_2;
> +    contourpy = contourpy-numpy_2;
> +  };

Same here:

```
$ nix why-depends --all --precise nixpkgs#python312Packages.{matplotlib,numpy} 
/nix/store/8w0d3p71dg4myj6srw5al38773b02gr2-python3.12-matplotlib-3.9.0
├───nix-support/propagated-build-inputs: ….12-kiwisolver-1.4.5 /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
│   → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
└───nix-support/propagated-build-inputs: …/nix/store/s9xsjvj4qldhkz70jznzd5kb5n40if64-python3.12-contourpy-1.2.1 /nix…
    → /nix/store/s9xsjvj4qldhkz70jznzd5kb5n40if64-python3.12-contourpy-1.2.1
    └───nix-support/propagated-build-inputs: …/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
        → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
```
