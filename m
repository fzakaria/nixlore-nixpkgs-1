From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 06:48:28 +0000
Message-ID: <327437.rc1734088737@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.d4f72255c14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734088737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5389,6 +5389,10 @@ self: super: with self; {
>  
>    h5py = callPackage ../development/python-modules/h5py { };
>  
> +  h5py-numpy_2 = self.h5py.override {
> +    numpy = numpy_2;
> +  };

On a 2nd thought, perhaps it'd be better to not propagate numpy in `h5py`, since:

```
$ nix why-depends --all --precise nixpkgs#python312Packages.{h5py,numpy}
/nix/store/mz66y00715zzxgzfsx415wr4nc8nxcbr-python3.12-h5py-3.11.0
└───nix-support/propagated-build-inputs: …/nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4 /nix/st…
    → /nix/store/jc6k07xdz70lfwbfiffz9m2wn6ag3699-python3.12-numpy-1.26.4
```
