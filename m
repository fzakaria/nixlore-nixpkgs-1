From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {mpich,openmpi}: optionally link against slurm's libpmi2
Date: Tue, 23 Jan 2024 17:58:24 +0000
Message-ID: <283071.rc1463723478@nixpkgs.nixlore.dev>
In-Reply-To: <283071.rc1463495559@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev> <283071.rc1463495559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071#discussion_r1463723478
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -51,19 +56,29 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optionals fortranSupport [ gfortran ];
>  
> -  configureFlags = lib.optional (!cudaSupport) "--disable-mca-dso"
> +  configureFlags =
> +    [
> +      "--with-ucc=${lib.getDev ucc}"
> +      "--with-ucx=${lib.getDev ucx}"
> +      "--with-ucx-libdir=${lib.getLib ucx}/lib"

I doubted because of:
```
❯ nix log nixpkgs#openmpi > old.log
❯ nix log .#openmpi > new.log
❯ diff old.log new.log
...
> checking looking for OFI libfabric in... (/nix/store/4crym3mdnp24333x11yv3wzlkak5lnci-libfabric-1.20.0-dev)
1263,1265c1284,1285
< checking --with-ucx value... simple ok (unspecified value)
< checking --with-ucx-libdir value... simple ok (unspecified value)
< checking for ucx... no
---
> checking --with-ucx value... sanity check ok (/nix/store/q534s1m6rhj6p6774bfaaq9jw126jd5i-ucx-1.15.0-dev)
> checking --with-ucx-libdir value... sanity check ok (/nix/store/sik8ws5jfzkxdlbw9rzf353fwpzcp1br-ucx-1.15.0/lib)
1269d1288
...
```
