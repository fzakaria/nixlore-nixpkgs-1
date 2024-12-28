From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Sat, 28 Dec 2024 16:44:07 +0000
Message-ID: <366528.rc1898951419@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1898111694@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1898111694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1898951419
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,27 @@
>    extraCmakeFlags ? { },
>    # Extra `buildInputs` - meant for packages that require more inputs
>    extraBuildInputs ? [ ],
> +  # If false, the `stdenv` argument will be used no matter what is the state of
> +  # extraCmakeFlags.GPU_API or config.cudaSupport . See logic for stdenv' below.
> +  overrideStdenv ? true,

> H'm, how do you intend to use this flag?

Not me, but see my reply to @markuskowa [here](https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1898951393).
